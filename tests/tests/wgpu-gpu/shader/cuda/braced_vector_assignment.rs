use super::{module_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 40 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let values = [
            seed + 20,
            seed + 10,
            seed + 30,
            0,
            0,
            0,
            3,
            91,
            92,
            93,
            94,
            1,
            2,
            97,
            98,
            3,
            91,
            92,
            93,
            94,
            1,
            2,
            97,
            98,
            1,
            2,
            0,
            0,
            seed,
            seed + 1,
            seed + 2,
            seed + 3,
            0,
            0,
            0,
            0,
        ];
        let base = 4 + lane * 40;
        expected[base..base + values.len()].copy_from_slice(&values);
    }
    vec![module_case(
        "native vector braced assignment preserves RHS order and temporary values",
        include_str!("../../../../../naga/tests/in/cuda/braced-vector-assignment-runtime.cu"),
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
