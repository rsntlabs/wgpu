mod common;

use common::TestFiles;

const SOURCE: &str = r#"
    template<int Bias> __global__ void tile_rows(const int input[][3],int output[][2]) {
        unsigned lane=threadIdx.x;
        __shared__ int scratch[Bias];scratch[lane]=input[lane][0];__syncthreads();
        output[lane][0]=input[lane][2]+Bias;output[lane][1]=scratch[(lane+1u)%4u];
    }
    template __global__ void tile_rows<7>(const int[][3],int[][2]);
    template __global__ void tile_rows<11>(const int[999][3],int[999][2]);
"#;

#[test]
fn cuda_kernel_template_fixed_rows_cli_selects_raw_instances_and_preserves_row_bindings() {
    for (entry, extent) in [("tile_rows<7>", 7), ("tile_rows<11>", 11)] {
        for compact in [false, true] {
            let files = TestFiles::new("cu", SOURCE);
            let outputs: Vec<_> = ["wgsl", "spv", "hlsl", "metal", "comp"]
                .iter()
                .map(|ext| files.output.with_extension(ext))
                .collect();
            let paths: Vec<_> = outputs.iter().map(|path| path.as_path()).collect();
            let mut args = vec!["--cuda-workgroup-size", "4,1,1", "--entry-point", entry];
            if compact {
                args.push("--compact");
            }
            let result = files.translate_outputs(&args, &paths);
            assert!(
                result.status.success(),
                "{}",
                String::from_utf8_lossy(&result.stderr)
            );
            for output in outputs {
                assert!(std::fs::metadata(output).unwrap().len() > 0);
            }
            let module = files.read_module();
            assert_eq!(module.entry_points.len(), 1);
            assert_eq!(module.entry_points[0].workgroup_size, [4, 1, 1]);
            let resources: Vec<_> = module
                .global_variables
                .iter()
                .filter_map(|(_, global)| global.binding.map(|binding| (binding, global)))
                .collect();
            assert_eq!(resources.len(), 2);
            for (binding, global) in resources {
                assert_eq!(binding.group, 0);
                let (expected_count, expected_access) = match binding.binding {
                    0 => (3, naga::StorageAccess::LOAD),
                    1 => (2, naga::StorageAccess::LOAD | naga::StorageAccess::STORE),
                    _ => panic!("unexpected resource"),
                };
                assert_eq!(
                    global.space,
                    naga::AddressSpace::Storage {
                        access: expected_access
                    }
                );
                let naga::TypeInner::Array {
                    base: row,
                    stride,
                    size: naga::ArraySize::Dynamic,
                } = module.types[global.ty].inner
                else {
                    panic!("expected dynamic row storage");
                };
                assert_eq!(stride, expected_count * 4);
                let naga::TypeInner::Array {
                    base: element,
                    stride: 4,
                    size: naga::ArraySize::Constant(count),
                } = module.types[row].inner
                else {
                    panic!("expected fixed row");
                };
                assert_eq!(count.get(), expected_count);
                assert_eq!(
                    module.types[element].inner,
                    naga::TypeInner::Scalar(naga::Scalar::I32)
                );
            }
            let extents: Vec<_> = module
                .global_variables
                .iter()
                .filter_map(|(_, global)| {
                    if global.space != naga::AddressSpace::WorkGroup {
                        return None;
                    }
                    let naga::TypeInner::Array {
                        size: naga::ArraySize::Constant(count),
                        ..
                    } = module.types[global.ty].inner
                    else {
                        panic!("expected scratch array");
                    };
                    Some(count.get())
                })
                .collect();
            assert_eq!(extents, [extent]);
        }
    }
}

#[test]
fn cuda_kernel_template_fixed_rows_cli_checks_every_requested_instance_before_entry_selection() {
    let source = r#"
        template<int Limit> __global__ __launch_bounds__(Limit) void tile_rows(const int input[][3],int output[][2]){output[threadIdx.x][0]=input[threadIdx.x][0];}
        template __global__ void tile_rows<4>(const int[][3],int[][2]);
        template __global__ void tile_rows<3>(const int[][3],int[][2]);
    "#;
    let files = TestFiles::new("cu", source);
    let result = files.translate(&[
        "--cuda-workgroup-size",
        "4,1,1",
        "--entry-point",
        "tile_rows<4>",
    ]);
    assert!(
        !result.status.success(),
        "invalid unselected instance must still be checked"
    );
    assert!(
        String::from_utf8_lossy(&result.stderr).contains("launch"),
        "{}",
        String::from_utf8_lossy(&result.stderr)
    );
}

#[test]
fn cuda_kernel_template_fixed_rows_cli_rejects_wrong_inner_types_and_normalized_duplicates() {
    for directive in [
        "template __global__ void tile_rows<7>(const int[][4],int[][2]);",
        "template __global__ void tile_rows<7>(int[][3],int[][2]);",
        "template __global__ void tile_rows<7>(const int[][3],const int[][2]);",
        "template __global__ void tile_rows<7>(const int[][3],int[][2]);template __global__ void tile_rows<7>(const Row*,Pair*);",
    ] {
        let source=format!("using Row=int[3];using Pair=int[2];template<int Bias> __global__ void tile_rows(const int input[][3],int output[][2]){{output[0][0]=input[0][0]+Bias;}}{directive}");
        let files=TestFiles::new("cu",&source);
        let result=files.translate(&["--cuda-workgroup-size","4,1,1"]);
        assert!(!result.status.success(),"{source}");
        let diagnostics=String::from_utf8_lossy(&result.stderr);
        assert!(diagnostics.contains("instantiation"),"{source}: {diagnostics}");
    }
}
