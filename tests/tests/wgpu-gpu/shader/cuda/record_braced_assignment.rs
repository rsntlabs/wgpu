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
    let initial = vec![GUARD; (1 + INPUT.len() * 8 + 1) * 7];
    let mut expected = initial.clone();
    for (lane, [x, y]) in INPUT.into_iter().take(COUNT).enumerate() {
        let selected = if lane & 1 != 0 {
            [29, 31, 17, 19, 1, 1, 1]
        } else {
            [23, 19, 29, 31, 1, 1, 1]
        };
        let base = (1 + lane * 8) * 7;
        for (row, values) in [
            (0, [0, 0, 0, 0, 1, 1, 1]),
            (1, [7, 11, 13, 0, 1, 1, 1]),
            (3, [y as u32, x as u32, 99, x as u32, 17, 19, 23]),
            (4, [31, 37, 1, 2, 2, 2, 47]),
            (5, selected),
            (6, selected),
        ] {
            expected[base + row * 7..base + row * 7 + 7].copy_from_slice(&values);
        }
    }
    vec![module_case(
        "record brace assignment snapshots self aliases before destination writes",
        include_str!("../../../../../naga/tests/in/cuda/record-braced-assignment-runtime.cu"),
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
