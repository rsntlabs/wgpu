use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [
        0,
        0x0080_0000,
        0x3f80_0000,
        0x7f7f_ffff,
        0x8000_0000,
        3,
        5,
        11,
    ];
    let initial = vec![GUARD; 4 + INPUT.len() * 16 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let row = [
            0x7f7f_ffff,
            0x0080_0000,
            0x3400_0000,
            2,
            24,
            6,
            9,
            (-125i32) as u32,
            128,
            1,
            2,
            u32::from(f32::from_bits(seed) >= f32::MIN_POSITIVE),
        ];
        let base = 4 + lane * 16;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "float headers preserve binary32 constants and promoted integer traits",
        include_str!("../../../../../naga/tests/in/cuda/float-header-runtime.cu"),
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
