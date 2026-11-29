use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 40 + 4];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let mut row = vec![
            1, 1, 1, 7, 1, 1, 11, 13, 1, 1, 11, 13, 17, 19, 23, 2, 2, 31, 37, 41, 1, 2, 1, 59, 61,
            67, 19, 23, 1, 19, 1, 1,
        ];
        row.extend(if bits & 1 != 0 {
            [29, 31, 1, 19, 1, 1]
        } else {
            [19, 23, 1, 29, 31, 1]
        });
        let base = 4 + lane * 40;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "dim3 brace assignment preserves default ones self-cycle and RHS capture",
        include_str!("../../../../../naga/tests/in/cuda/dim3-braced-assignment-runtime.cu"),
        [4, 1, 1],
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
    )]
}
