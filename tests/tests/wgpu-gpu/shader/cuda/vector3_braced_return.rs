use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0x5a5a_5a5a;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[u32; 3]; 8] = [
        [1, 11, 21],
        [2, 12, 22],
        [7, 17, 27],
        [31, 41, 51],
        [99, 109, 119],
        [3, 13, 23],
        [5, 15, 25],
        [9, 19, 29],
    ];
    let initial = vec![GUARD; (1 + INPUT.len() * 8 + 1) * 3];
    let mut expected = initial.clone();
    for (lane, [x, y, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let first = if lane & 1 != 0 { 1 } else { 4 };
        let base = (1 + lane * 8) * 3;
        for (row, values) in [
            (0, [first, first + 1, first + 2]),
            (1, [7, 0, 0]),
            (3, [0, 0, 0]),
            (4, [1, 2, 0]),
            (5, [z, x, y]),
            (6, [first + 2, 17, 19]),
        ] {
            expected[base + row * 3..base + row * 3 + 3].copy_from_slice(&values);
        }
    }
    vec![module_case(
        "packed vector3 brace returns preserve rows and selected clauses",
        include_str!("../../../../../naga/tests/in/cuda/vector3-braced-return-runtime.cu"),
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
