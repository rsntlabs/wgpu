use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};

const GUARD: u64 = 0xdead_beef_0123_4567;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u64; 8] = [0, 1, 1 << 63, u64::MAX, 0xfedc_ba98_7654_3210, 7, 9, 11];
    let initial = vec![GUARD; 2 + INPUT.len() * 8 + 2];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = 2 + lane * 8;
        expected[base..base + 8].copy_from_slice(&[
            bits,
            bits,
            1,
            2,
            3,
            4,
            u64::from(bits >> 63 != 0),
            lane as u64 + 1,
        ]);
    }
    vec![module_case_with_options_and_capabilities(
        "stdint64 LP64 aliases preserve storage bits and distinct long overloads",
        include_str!("../../../../../naga/tests/in/cuda/stdint64-header.cu"),
        &naga::front::cuda::Options {
            workgroup_size: [4, 1, 1],
            ..Default::default()
        },
        &expected,
        naga::valid::Capabilities::SHADER_INT64,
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
                wgpu::BufferBindingType::Storage { read_only: true },
                &INPUT,
            ),
            ShaderBuffer::new(
                2,
                wgpu::BufferBindingType::Storage { read_only: false },
                &initial,
            ),
            ShaderBuffer::new(
                3,
                wgpu::BufferBindingType::Uniform,
                &[COUNT as u32, 777, 888, 999],
            ),
        ],
        2,
        [2, 1, 1],
    )]
}
