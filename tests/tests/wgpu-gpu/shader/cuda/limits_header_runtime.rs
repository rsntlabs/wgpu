use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 0x7fff_ffff, 0x8000_0000, 0x89ab_cdef, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 12 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let row = [seed, !seed, 1, 1, 1, 2, 65535, (-32768i32) as u32];
        let base = 4 + lane * 12;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "limits headers preserve promoted macro types and exact word masks",
        include_str!("../../../../../naga/tests/in/cuda/limits-header-runtime.cu"),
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
