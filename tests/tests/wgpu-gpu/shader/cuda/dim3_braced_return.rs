use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 28 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let (x, y, z, c) = if lane & 1 != 0 {
            (1, 2, 1, 2)
        } else {
            (4, 5, 6, 6)
        };
        let row = [
            1,
            1,
            1,
            7,
            1,
            1,
            11,
            13,
            1,
            17,
            19,
            23,
            seed + 1,
            seed + 2,
            seed + 3,
            29,
            31,
            37,
            x,
            y,
            z,
            c,
            11,
            22,
        ];
        let base = 4 + lane * 28;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "dim3 brace returns preserve constructor defaults and selected effects",
        include_str!("../../../../../naga/tests/in/cuda/dim3-braced-return-runtime.cu"),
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
