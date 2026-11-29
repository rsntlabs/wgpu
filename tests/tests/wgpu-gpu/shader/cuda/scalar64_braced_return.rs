use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};
const GUARD: u64 = 0xdead_beef_0123_4567;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 24 + 4];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let f = u64::from(bits & 1 != 0);
        let row = [
            1 << 63,
            i64::MAX as u64,
            u64::MAX,
            1 << 63,
            u64::MAX,
            0,
            0,
            0,
            0,
            1,
            2,
            3,
            4,
            f,
            f,
            f + 1,
            f + 1,
            1,
            3,
        ];
        let base = 4 + lane * 24;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case_with_options_and_capabilities(
        "scalar64 braced returns preserve source identity extrema and selected effects",
        include_str!("../../../../../naga/tests/in/cuda/scalar64-braced-return-runtime.cu"),
        &naga::front::cuda::Options {
            workgroup_size: [4, 1, 1],
            ..Default::default()
        },
        &expected,
        naga::valid::Capabilities::SHADER_INT64,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: true },
                &INPUT,
            ),
            ShaderBuffer::new(
                1,
                wgpu::BufferBindingType::Storage { read_only: false },
                &initial,
            ),
            ShaderBuffer::new(
                2,
                wgpu::BufferBindingType::Uniform,
                &[COUNT as u32, 777, 888, 999],
            ),
        ],
        1,
        [2, 1, 1],
    )]
}
