use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0x5a5a_5a5a;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i32; 2]; 8] = [
        [-7, 11],
        [-13, 17],
        [19, 23],
        [-29, 31],
        [37, -41],
        [43, 47],
        [53, 59],
        [61, 67],
    ];
    let initial = vec![GUARD; (1 + INPUT.len() * 6 + 1) * 7];
    let mut expected = initial.clone();
    for (lane, [x, y]) in INPUT.into_iter().take(COUNT).enumerate() {
        let early = lane & 1 != 0;
        let first = if early { 1 } else { 4 };
        let base = (1 + lane * 6) * 7;
        let pair = if early {
            [x as u32, y as u32]
        } else {
            [71, 73]
        };
        for (row, values) in [
            (0, [0, 0, 0, 0, 1, 1, 1]),
            (1, [7, 11, 13, 0, 1, 1, 1]),
            (
                2,
                [
                    first,
                    first + 1,
                    first + 2,
                    first + 3,
                    first + 4,
                    first + 5,
                    1,
                ],
            ),
            (4, [pair[0], pair[1], 17, 19, 23, 29, 31]),
            (5, [first + 5, 41, 43, 47, 53, 59, 61]),
        ] {
            expected[base + row * 7..base + row * 7 + 7].copy_from_slice(&values);
        }
    }
    vec![module_case(
        "record brace returns preserve nested defaults copies and ordered clauses",
        include_str!("../../../../../naga/tests/in/cuda/record-braced-return-runtime.cu"),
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
