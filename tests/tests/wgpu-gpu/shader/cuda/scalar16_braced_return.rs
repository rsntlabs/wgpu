use super::{module_case_with_options_and_capabilities, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 12 + 4];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let first = u32::from(bits & 1 != 0);
        let row = [
            (-32768i32) as u32,
            32767,
            0,
            65535,
            0,
            first,
            first,
            first + 1,
            first + 1,
            (-7i32) as u32,
            65535,
        ];
        let base = 4 + lane * 12;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case_with_options_and_capabilities(
        "scalar16 braced returns preserve sign extension and selected effects",
        include_str!("../../../../../naga/tests/in/cuda/scalar16-braced-return-runtime.cu"),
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
