use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 8 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let row = [seed + 7, seed + 7, 1, 1, seed, seed];
        let base = 4 + lane * 8;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "inline hints preserve advisory calls and once-only reference effects",
        include_str!("../../../../../naga/tests/in/cuda/inline-hint-runtime.cu"),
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
