use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0x5a5a_5a5a;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 1 + INPUT.len() * 12 + 1];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let effect = if lane & 1 != 0 { 1 } else { 4 };
        let row = [0, 0, 0, seed, 3, effect, effect, seed, seed + 1, 3];
        let base = 1 + lane * 12;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "packed vector1 brace returns retain empty copy and selected effects",
        include_str!("../../../../../naga/tests/in/cuda/vector1-braced-return-runtime.cu"),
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
