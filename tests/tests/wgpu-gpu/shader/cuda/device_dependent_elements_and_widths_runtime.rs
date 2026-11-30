use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: i32 = 0x5a5a_5a5a;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i32; 4]; 8] = [
        [-7, 11, 21, -31],
        [-13, 17, 22, 33],
        [19, 23, -27, 35],
        [-29, 31, 51, -37],
        [37, -41, 119, 39],
        [43, 47, 53, 41],
        [59, 61, 67, 43],
        [71, 73, 79, 45],
    ];
    [("int", 3), ("float", 4)]
        .into_iter()
        .map(|(ty, width)| {
            let initial = vec![GUARD; (1 + INPUT.len() * 4 + 1) * 2];
            let mut expected = initial.clone();
            for (lane, row) in INPUT.into_iter().take(COUNT).enumerate() {
                let base = (1 + lane * 4) * 2;
                expected[base..base + 6].copy_from_slice(&[
                    row[width as usize - 1],
                    row[0],
                    lane as i32 + 1,
                    2,
                    if ty == "int" { 33 } else { 4 },
                    width * 4,
                ]);
            }
            let input = if ty == "int" {
                let values = INPUT.map(|[x, y, z, _]| [x, y, z]);
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &values,
                )
            } else {
                let values = INPUT.map(|row| row.map(|value| value as f32));
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &values,
                )
            };
            module_entry_case(
                "device templates deduce row elements and widths and preserve effects",
                include_str!(
                    "../../../../../naga/tests/in/cuda/device-dependent-elements-and-widths-runtime.cu"
                ),
                [4, 1, 1],
                &format!("device_typed_bound_rows<{ty},{width}>"),
                &expected,
            )
            .module_buffers(
                vec![
                    input,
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
            )
        })
        .collect()
}
