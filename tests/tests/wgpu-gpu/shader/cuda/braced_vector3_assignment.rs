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
    let initial = vec![GUARD; (1 + INPUT.len() * 6 + 1) * 3];
    let mut expected = initial.clone();
    for (lane, [x, y, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = (1 + lane * 6) * 3;
        expected[base..base + 3].copy_from_slice(&[z, x, y]);
        expected[base + 3..base + 6].copy_from_slice(&[x + 30, 0, 0]);
        expected[base + 9..base + 12].copy_from_slice(&[1, 2, 3]);
        expected[base + 12..base + 15].copy_from_slice(&[4, x + 2, 0]);
    }
    vec![module_case(
        "vector3 braced assignment preserves packed stride and adjacent elements",
        include_str!("../../../../../naga/tests/in/cuda/braced-vector3-assignment-runtime.cu"),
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
