use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 28 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let first = if seed & 1 != 0 { 1 } else { 4 };
        let row = [
            first,
            first + 1,
            first + 2,
            first + 3,
            first + 4,
            first + 5,
            first + 5,
            7,
            0,
            0,
            0,
            0,
            0,
            1,
            2,
            3,
            4,
            0,
            0,
            11,
            13,
            17,
            19,
            seed,
            seed + 1,
        ];
        let base = 4 + lane * 28;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "native vector brace returns preserve clauses and partial lanes",
        include_str!("../../../../../naga/tests/in/cuda/vector-braced-return-runtime.cu"),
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
