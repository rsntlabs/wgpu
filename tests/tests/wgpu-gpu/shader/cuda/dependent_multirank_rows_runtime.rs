use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: i32 = 0x5a5a_5a5a;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[[i32; 3]; 2]; 8] = [
        [[-7, 11, 21], [23, 25, 27]],
        [[-13, 17, 22], [29, 31, 33]],
        [[19, 23, -27], [35, 37, -39]],
        [[-29, 31, 51], [41, 43, 45]],
        [[37, -41, 119], [47, 49, -51]],
        [[43, 47, 53], [55, 57, 59]],
        [[59, 61, 67], [69, 71, 73]],
        [[71, 73, 79], [81, 83, 85]],
    ];
    ["int", "float"]
        .into_iter()
        .map(|ty| {
            let initial = vec![GUARD; (1 + INPUT.len() * 4 + 1) * 2];
            let mut expected = initial.clone();
            for (lane, [first, second]) in INPUT.into_iter().take(COUNT).enumerate() {
                let base = (1 + lane * 4) * 2;
                expected[base..base + 6].copy_from_slice(&[
                    second[2],
                    first[1],
                    lane as i32 + 1,
                    2,
                    first[0],
                    2,
                ]);
            }
            let input = if ty == "int" {
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &INPUT,
                )
            } else {
                let values = INPUT.map(|plane| plane.map(|row| row.map(|value| value as f32)));
                ShaderBuffer::new(
                    0,
                    wgpu::BufferBindingType::Storage { read_only: true },
                    &values,
                )
            };
            module_entry_case(
                "dependent multi-rank rows preserve shape ordering and 24-byte stride",
                include_str!(
                    "../../../../../naga/tests/in/cuda/dependent-multirank-rows-runtime.cu"
                ),
                [4, 1, 1],
                &format!("multi_rows<{ty}>"),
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
