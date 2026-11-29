use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: i32 = 0x5a5a_5a5a;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [i32; 8] = [-7, 0, 7, 31, 99, -3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 8 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let row = [seed + 3, seed + 3, 1, -3, seed + 1, 1];
        let base = 4 + lane * 8;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "GNU signed spellings preserve signed identity and once-only effects",
        include_str!("../../../../../naga/tests/in/cuda/gnu-signed-runtime.cu"),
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
