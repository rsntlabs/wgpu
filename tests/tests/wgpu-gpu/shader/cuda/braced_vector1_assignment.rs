use super::{module_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 1 + INPUT.len() * 8 + 1];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = 1 + lane * 8;
        expected[base..base + 7].copy_from_slice(&[seed + 10, 1, 2, 0, seed, 2, 0]);
    }
    vec![module_case(
        "vector1 braced assignment retains scalar stride and ordered destination",
        include_str!("../../../../../naga/tests/in/cuda/braced-vector1-assignment-runtime.cu"),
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
