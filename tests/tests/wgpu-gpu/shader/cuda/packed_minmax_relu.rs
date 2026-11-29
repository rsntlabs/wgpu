use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;
const STRIDE: usize = 12;
const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/packed-minmax-relu.cu");

fn oracle(a: u32, b: u32) -> [u32; 2] {
    let a = a.to_le_bytes();
    let b = b.to_le_bytes();
    let mut high_bytes = [0; 4];
    let mut low_bytes = [0; 4];
    for lane in 0..2 {
        let index = lane * 2;
        let x = i64::from(i16::from_le_bytes([a[index], a[index + 1]]));
        let y = i64::from(i16::from_le_bytes([b[index], b[index + 1]]));
        let distance = (x - y).abs();
        let high = (x + y + distance) / 2;
        let low = (x + y - distance) / 2;
        let high = u16::try_from((high + high.abs()) / 2)
            .unwrap()
            .to_le_bytes();
        let low = u16::try_from((low + low.abs()) / 2).unwrap().to_le_bytes();
        high_bytes[index..index + 2].copy_from_slice(&high);
        low_bytes[index..index + 2].copy_from_slice(&low);
    }
    [
        u32::from_le_bytes(high_bytes),
        u32::from_le_bytes(low_bytes),
    ]
}

fn inputs() -> Vec<u32> {
    let mut input = Vec::new();
    let edges = [
        0,
        1,
        0x0001_0001,
        0x7fff_7fff,
        0x8000_8000,
        0x8001_8001,
        0xffff_ffff,
        0x8000_7fff,
        0x7fff_8000,
        0x0001_ffff,
        0xffff_0001,
        0x0000_8000,
        0x8000_0000,
        0x1234_fedc,
        0xfedc_1234,
    ];
    for a in edges {
        for b in edges {
            input.extend([a, b]);
        }
    }
    for value in 0..65536u32 {
        let a = value | (((value * 40503 + 77) & 0xffff) << 16);
        let b = ((value * 257 + 1) & 0xffff) | (((value * 31337 + 12345) & 0xffff) << 16);
        input.extend([a, b]);
    }
    let mut state = 0x0000_16e1u32;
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
        let [high, low] = oracle(pair[0], pair[1]);
        let base = 4 + index * STRIDE;
        expected[base..base + STRIDE].copy_from_slice(&[
            high,
            low,
            high,
            low,
            0x0008_0008,
            0x0001_0001,
            2,
            2,
            high,
            low,
            (index * 2 + 2) as u32,
            1,
        ]);
    }
    assert_eq!(oracle(0x8000_7fff, 0x7fff_8000), [0x7fff_7fff, 0]);
    assert_eq!(oracle(0xffff_ffff, 0x0001_0001), [0x0001_0001, 0]);
    assert_eq!(oracle(0x0000_8000, 0x0007_0001), [0x0007_0001, 0]);
    let captured = format!(
        "__device__ unsigned __vimax_s16x2_relu(bool a, bool b) {{ return 77u; }}\n\
         __device__ unsigned __vimin_s16x2_relu(bool a, bool b) {{ return 88u; }}\n{SOURCE}"
    );
    [("direct", SOURCE.to_owned()), ("captured", captured)]
        .into_iter()
        .map(|(label, source)| {
            let initial = vec![SENTINEL; expected.len()];
            module_case(
                &format!("packed signed min/max ReLU {label} clamps independent halfwords with once-only effects"),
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
