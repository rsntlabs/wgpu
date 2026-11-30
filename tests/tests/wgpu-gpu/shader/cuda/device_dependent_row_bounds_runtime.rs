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
    [3, 4]
        .into_iter()
        .map(|width| {
            let initial = vec![GUARD; (1 + INPUT.len() * 4 + 1) * 2];
            let mut expected = initial.clone();
            for (lane, row) in INPUT.into_iter().take(COUNT).enumerate() {
                let base = (1 + lane * 4) * 2;
                expected[base..base + 6].copy_from_slice(&[
                    row[width as usize - 1],
                    row[0],
                    lane as i32 + 1,
                    2,
                    if width == 3 { 33 } else { 4 },
                    width * 4,
                ]);
            }
            let input = if width == 4 {
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &INPUT,
                )
            } else {
                let rows = INPUT.map(|row| [row[0], row[1], row[2]]);
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &rows,
                )
            };
            module_entry_case(
                "device dependent bounds deduce width before defaults and preserve effects",
                include_str!(
                    "../../../../../naga/tests/in/cuda/device-dependent-row-bounds-runtime.cu"
                ),
                [4, 1, 1],
                &format!("device_bound_rows<{width}>"),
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
