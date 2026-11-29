use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;
const STRIDE: usize = 12;
const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/signed-minmax3.cu");

fn oracle(a: i32, b: i32, c: i32) -> [u32; 2] {
    let mut ordered = [a, b, c];
    ordered.sort_unstable();
    [ordered[2] as u32, ordered[0] as u32]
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
            (-2i32) as u32,
            (-11i32) as u32,
            3,
            3,
            high,
            low,
            (index * 3 + 3) as u32,
            1,
        ]);
    }
    assert_eq!(
        oracle(i32::MIN, 1, i32::MAX),
        [i32::MAX as u32, i32::MIN as u32]
    );
    assert_eq!(oracle(-1, 3, 7), [7, u32::MAX]);
    assert_eq!(oracle(-7, -3, -1), [u32::MAX, (-7i32) as u32]);
    assert_eq!(oracle(i32::MIN, i32::MIN, i32::MIN), [i32::MIN as u32; 2]);
    assert_eq!(oracle(16777216, 16777217, 16777215), [16777217, 16777215]);
    let captured = format!(
        "__device__ int __vimax3_s32(bool a, bool b, bool c) {{ return 77; }}\n\
         __device__ int __vimin3_s32(bool a, bool b, bool c) {{ return 88; }}\n{SOURCE}"
    );
    [("direct", SOURCE.to_owned()), ("captured", captured)]
        .into_iter()
        .map(|(label, source)| {
            let initial = vec![SENTINEL; expected.len()];
            module_case(
                &format!(
                    "signed three-way min/max {label} preserves every operand and ordered effects"
                ),
                &source,
                [4, 1, 1],
                &expected,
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
                        &initial,
                    ),
                    ShaderBuffer::new(
                        2,
                        wgpu::BufferBindingType::Uniform,
                        &[count as u32, 777, 888, 999],
                    ),
                ],
                1,
                [(count as u32).div_ceil(4) + 1, 1, 1],
            )
        })
        .collect()
}
