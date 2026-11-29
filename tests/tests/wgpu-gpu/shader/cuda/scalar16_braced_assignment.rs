use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};
const HALF_GUARD: u16 = 0x5a5a;
const WORD_GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [i16; 8] = [-32768, -1, 0, 32767, -1234, 7, 9, 11];
    let initial = vec![HALF_GUARD; 2 + INPUT.len() * 8 + 2];
    let mut expected = initial.clone();
    let word_initial = vec![WORD_GUARD; 4 + INPUT.len() * 8 + 4];
    let mut word_expected = word_initial.clone();
    for (lane, input) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = 2 + lane * 8;
        expected[base..base + 5].copy_from_slice(&[0x8000, 0x7fff, 0, 1, input as u16]);
        let offset = 4 + lane * 8;
        word_expected[offset..offset + 6].copy_from_slice(&[65535, 32768, 0, 2, 9, 7]);
    }
    assert_eq!(expected.len() % 2, 0);
    [true, false]
        .into_iter()
        .map(|halves| {
            let words = if halves {
                expected
                    .chunks_exact(2)
                    .map(|p| {
                        let a = p[0].to_ne_bytes();
                        let b = p[1].to_ne_bytes();
                        u32::from_ne_bytes([a[0], a[1], b[0], b[1]])
                    })
                    .collect::<Vec<_>>()
            } else {
                word_expected.clone()
            };
            module_case_with_options_and_capabilities(
                if halves {
                    "scalar16 signed extrema retain neighboring halfwords"
                } else {
                    "scalar16 unsigned resets and once-only index"
                },
                include_str!(
                    "../../../../../naga/tests/in/cuda/scalar16-braced-assignment-runtime.cu"
                ),
                &naga::front::cuda::Options {
                    workgroup_size: [4, 1, 1],
                    ..Default::default()
                },
                &words,
                naga::valid::Capabilities::SHADER_INT16,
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
                        wgpu::BufferBindingType::Storage { read_only: false },
                        &word_initial,
                    ),
                    ShaderBuffer::new(
                        3,
                        wgpu::BufferBindingType::Uniform,
                        &[COUNT as u32, 777, 888, 999],
                    ),
                ],
                if halves { 1 } else { 2 },
                [2, 1, 1],
            )
        })
        .collect()
}
