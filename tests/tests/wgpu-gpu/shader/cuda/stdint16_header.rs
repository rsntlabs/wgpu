use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};

const GUARD: u16 = 0xa55a;

pub(super) fn cases() -> Vec<ShaderTest> {
    let input = [i16::MIN, -1, 0, i16::MAX, -0x1234, 29, 71, 93];
    let expected = [
        GUARD, GUARD, 0x8000, 0xffff, 0, 0x7fff, 0xedcc, GUARD, GUARD, GUARD, GUARD, GUARD,
    ];
    vec![module_case_with_options_and_capabilities(
        "stdint16 exact aliases retain halfword neighbors and signed conversion",
        include_str!("../../../../../naga/tests/in/cuda/stdint16-header.cu"),
        &naga::front::cuda::Options {
            workgroup_size: [4, 1, 1],
            ..Default::default()
        },
        &expected,
        naga::valid::Capabilities::SHADER_INT16,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: true },
                &input,
            ),
            ShaderBuffer::new(
                1,
                wgpu::BufferBindingType::Storage { read_only: false },
                &[GUARD; 12],
            ),
            ShaderBuffer::new(2, wgpu::BufferBindingType::Uniform, &[5u32, 777, 888, 999]),
        ],
        1,
        [2, 1, 1],
    )]
}
