use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;
const STRIDE: usize = 12;
const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/signed-minmax-relu.cu");

fn oracle(a: i32, b: i32) -> [u32; 2] {
    let (a, b) = (i64::from(a), i64::from(b));
    let distance = (a - b).abs();
    let high = (a + b + distance) / 2;
    let low = (a + b - distance) / 2;
    [
        u32::try_from((high + high.abs()) / 2).unwrap(),
        u32::try_from((low + low.abs()) / 2).unwrap(),
    ]
}

fn inputs() -> Vec<u32> {
    let mut input = Vec::new();
    let edges = [
        i32::MIN,
        i32::MIN + 1,
        -65536,
        -32768,
        -128,
        -1,
        0,
        1,
        127,
        32767,
        65535,
        16777215,
        16777216,
        16777217,
        i32::MAX - 1,
        i32::MAX,
    ];
    for a in edges {
        for b in edges {
            input.extend([a as u32, b as u32]);
        }
    }
    for bit in 0..32 {
        let value = (1u32 << bit) as i32;
        for other in [0, -1, 1, !value, i32::MIN, i32::MAX] {
            input.extend([value as u32, other as u32, other as u32, value as u32]);
        }
    }
    let mut state = 0x0051_a9e1u32;
    for _ in 0..1024 {
        state = state.wrapping_mul(1664525).wrapping_add(1013904223);
        let a = state;
        state = state.wrapping_mul(1664525).wrapping_add(1013904223);
        input.extend([a, state]);
    }
    input
}

pub(super) fn cases() -> Vec<ShaderTest> {
    let input = inputs();
    let count = input.len() / 2;
    let mut expected = vec![SENTINEL; count * STRIDE + 8];
    for (index, pair) in input.chunks_exact(2).enumerate() {
        let [high, low] = oracle(pair[0] as i32, pair[1] as i32);
        let base = 4 + index * STRIDE;
        expected[base..base + STRIDE].copy_from_slice(&[
            high,
            low,
            high,
            low,
            8,
            1,
            2,
            2,
            high,
            low,
            (index * 2 + 2) as u32,
            1,
        ]);
    }
    assert_eq!(oracle(i32::MIN, i32::MAX), [i32::MAX as u32, 0]);
    assert_eq!(oracle(-1, 7), [7, 0]);
    assert_eq!(oracle(16777217, 16777216), [16777217, 16777216]);
    let captured = format!(
        "__device__ int __vimax_s32_relu(bool a, bool b) {{ return 77; }}\n\
         __device__ int __vimin_s32_relu(bool a, bool b) {{ return 88; }}\n{SOURCE}"
    );
    [("direct", SOURCE.to_owned()), ("captured", captured)]
        .into_iter()
        .map(|(label, source)| {
            let initial = vec![SENTINEL; expected.len()];
            module_case(
                &format!("signed scalar min/max ReLU {label} preserves exact endpoints and once-only operand effects"),
                &source,
                [4, 1, 1],
                &expected,
            )
            .module_buffers(
                vec![
                    ShaderBuffer::new(0, wgpu::BufferBindingType::Storage { read_only: true }, &input),
                    ShaderBuffer::new(1, wgpu::BufferBindingType::Storage { read_only: false }, &initial),
                    ShaderBuffer::new(2, wgpu::BufferBindingType::Uniform, &[count as u32, 777, 888, 999]),
                ],
                1,
                [(count as u32).div_ceil(4) + 1, 1, 1],
            )
        })
        .collect()
}
