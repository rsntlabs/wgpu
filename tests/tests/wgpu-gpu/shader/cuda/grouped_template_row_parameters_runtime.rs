use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: i32 = 0x5a5a_5a5a;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i32; 3]; 8] = [
        [-7, 11, 21],
        [-13, 17, 22],
        [19, 23, -27],
        [-29, 31, 51],
        [37, -41, 119],
        [43, 47, 53],
        [59, 61, 67],
        [71, 73, 79],
    ];
    [7, 11]
        .into_iter()
        .map(|bias| {
            let initial = vec![GUARD; (1 + INPUT.len() * 3 + 1) * 2];
            let mut expected = initial.clone();
            for (lane, [x, y, z]) in INPUT.into_iter().take(COUNT).enumerate() {
                let base = (1 + lane * 3) * 2;
                expected[base..base + 4].copy_from_slice(&[z + bias, y + bias, x, lane as i32 + 1]);
            }
            module_entry_case(
                "grouped template rows preserve specialization, cursor and row ABI",
                include_str!(
                    "../../../../../naga/tests/in/cuda/grouped-template-row-parameters-runtime.cu"
                ),
                [4, 1, 1],
                &format!("grouped_template_rows<{bias}>"),
                &expected,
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
            )
        })
        .collect()
}
