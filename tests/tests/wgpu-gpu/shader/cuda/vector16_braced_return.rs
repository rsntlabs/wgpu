use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};

const HALF_GUARD: u16 = 0x5a5a;
const WORD_GUARD: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i16; 3]; 8] = [
        [-32768, -1, 32767],
        [-7, 0, 9],
        [1, 2, 3],
        [-9, 11, -13],
        [99, -109, 119],
        [3, 5, 7],
        [9, 11, 13],
        [15, 17, 19],
    ];
    let initial = vec![HALF_GUARD; (1 + INPUT.len() * 8 + 1) * 3];
    let mut expected = initial.clone();
    let word_initial = vec![WORD_GUARD; 4 + INPUT.len() * 12 + 4];
    let mut word_expected = word_initial.clone();
    for (lane, [x, y, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let first: i16 = if lane & 1 != 0 { 1 } else { 4 };
        let base = (1 + lane * 8) * 3;
        for (row, values) in [
            (0, [first, first + 1, first + 2]),
            (1, [x, y, z]),
            (3, [-7, -32768, 32767]),
            (4, [-9, 0, 0]),
            (5, [0, first + 2, 0]),
            (6, [0, 0, 0]),
        ] {
            expected[base + row * 3..base + row * 3 + 3]
                .copy_from_slice(&values.map(|value| value as u16));
        }
        let offset = 4 + lane * 12;
        word_expected[offset..offset + 10].copy_from_slice(&[
            65535,
            65535,
            32768,
            65535,
            32768,
            0,
            0,
            (-7i32) as u32,
            (-32768i32) as u32,
            (first + 2) as u32,
        ]);
    }
    assert_eq!(expected.len() % 2, 0);
    [true, false]
        .into_iter()
        .map(|half_output| {
            let words: Vec<u32> = if half_output {
                expected
                    .chunks_exact(2)
                    .map(|pair| {
                        let a = pair[0].to_ne_bytes();
                        let b = pair[1].to_ne_bytes();
                        u32::from_ne_bytes([a[0], a[1], b[0], b[1]])
                    })
                    .collect()
            } else {
                word_expected.clone()
            };
            module_case_with_options_and_capabilities(
                if half_output {
                    "short vector returns retain six-byte rows and selected effects"
                } else {
                    "ushort vector returns preserve maxima and signed widening"
                },
                include_str!("../../../../../naga/tests/in/cuda/vector16-braced-return-runtime.cu"),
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
                if half_output { 1 } else { 2 },
                [2, 1, 1],
            )
        })
        .collect()
}
