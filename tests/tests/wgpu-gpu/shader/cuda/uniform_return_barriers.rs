use super::{module_case, module_ir_case, ShaderBuffer, ShaderTest};

const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/uniform-return-barriers.cu");
const SENTINEL: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    cases_with(module_case)
}

pub(super) fn native_ir_cases() -> Vec<ShaderTest> {
    cases_with(module_ir_case)
}

fn cases_with(build_case: fn(&str, &str, [u32; 3], &[u32]) -> ShaderTest) -> Vec<ShaderTest> {
    [(0u32, 2u32), (1, 0), (1, 1), (1, 2)]
        .into_iter()
        .map(|(enabled, tiles)| {
            let input = [2u32, 5, 11, 17, 23, 31, 43, 59, 71, 89, 101, 127];
            let mut expected = [SENTINEL; 20];
            if enabled != 0 {
                for block in 0..tiles as usize {
                    let distance = if block + 1 < tiles as usize { 2 } else { 1 };
                    for lane in 0..4 {
                        expected[4 + block * 4 + lane] = input[block * 4 + (lane + distance) % 4];
                    }
                }
            }
            build_case(
                &format!("uniform early-return guards exchange whole tiles: enabled={enabled}, tiles={tiles}"),
                SOURCE,
                [4, 1, 1],
                &expected,
            )
            .module_buffers(
                vec![
                    ShaderBuffer::new(0, wgpu::BufferBindingType::Storage { read_only: true }, &input),
                    ShaderBuffer::new(1, wgpu::BufferBindingType::Storage { read_only: false }, &[SENTINEL; 20]),
                    ShaderBuffer::new(2, wgpu::BufferBindingType::Uniform, &[tiles, 777, 888, 999]),
                    ShaderBuffer::new(3, wgpu::BufferBindingType::Uniform, &[enabled, 777, 888, 999]),
                ],
                1,
                [3, 1, 1],
            )
        })
        .collect()
}
