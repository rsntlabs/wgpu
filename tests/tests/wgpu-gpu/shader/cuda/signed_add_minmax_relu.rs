use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;
const STRIDE: usize = 20;
const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/signed-add-minmax-relu.cu");

fn oracle(a: i32, b: i32, c: i32) -> [u32; 2] {
    let sum = i64::from(a) + i64::from(b);
    let wrapped = (sum + (1i64 << 31)).rem_euclid(1i64 << 32) - (1i64 << 31);
    let mut ordered = [i32::try_from(wrapped).unwrap(), c];
    ordered.sort_unstable();
    let high = i64::from(ordered[1]);
    let low = i64::from(ordered[0]);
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
        -1,
        0,
        1,
        65535,
        16777216,
        16777217,
        i32::MAX - 1,
        i32::MAX,
    ];
    for a in edges {
        for b in edges {
            for c in edges {
                input.extend([a as u32, b as u32, c as u32]);
            }
        }
    }
    for bit in 0..32 {
        let a = (1u32 << bit) as i32;
        let b = !a;
        for c in [i32::MIN, -1, 0, 1, i32::MAX] {
            for [a, b, c] in [
                [a, b, c],
                [a, c, b],
                [b, a, c],
                [b, c, a],
                [c, a, b],
                [c, b, a],
            ] {
                input.extend([a as u32, b as u32, c as u32]);
            }
        }
    }
    let mut state = 0x0000_3e1au32;
    for _ in 0..1024 {
        let mut triple = [0; 3];
        for word in &mut triple {
            state = state.wrapping_mul(1664525).wrapping_add(1013904223);
            *word = state;
        }
        input.extend(triple);
    }
    input
}

pub(super) fn cases() -> Vec<ShaderTest> {
    let input = inputs();
    let count = input.len() / 3;
    let mut expected = vec![SENTINEL; count * STRIDE + 8];
    for (index, triple) in input.chunks_exact(3).enumerate() {
        let [high, low] = oracle(triple[0] as i32, triple[1] as i32, triple[2] as i32);
        let base = 4 + index * STRIDE;
        expected[base..base + STRIDE].copy_from_slice(&[
            high,
            low,
            high,
            low,
            12,
            9,
            3,
            3,
            high,
            low,
            (index * 3 + 3) as u32,
            1,
            0,
            0,
            i32::MAX as u32,
            0,
            1,
            0,
            0,
            1,
        ]);
    }
    assert_eq!(oracle(i32::MAX, 1, 0), [0, 0]);
    assert_eq!(oracle(i32::MIN, -1, 0), [i32::MAX as u32, 0]);
    assert_eq!(oracle(i32::MAX, i32::MAX, -1), [0, 0]);
    assert_eq!(oracle(1, 2, 10), [10, 3]);
    assert_eq!(oracle(-1, -2, -10), [0, 0]);
    assert_eq!(oracle(3, -2, 9), [9, 1]);
    let captured = format!(
        "__device__ int __viaddmax_s32_relu(bool a, bool b, bool c) {{ return 77; }}\n\
         __device__ int __viaddmin_s32_relu(bool a, bool b, bool c) {{ return 88; }}\n{SOURCE}"
    );
    [("direct", SOURCE.to_owned()), ("captured", captured)]
        .into_iter()
        .map(|(label, source)| {
            let initial = vec![SENTINEL; expected.len()];
            module_case(
                &format!("signed wrapped add-min/max ReLU {label} preserves every operand and ordered effects"),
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
