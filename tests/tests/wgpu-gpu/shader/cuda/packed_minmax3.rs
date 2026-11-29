use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;
const STRIDE: usize = 12;
const SOURCE: &str = include_str!("../../../../../naga/tests/in/cuda/packed-minmax3.cu");

fn oracle(a: u32, b: u32, c: u32) -> [u32; 2] {
    let words = [a.to_le_bytes(), b.to_le_bytes(), c.to_le_bytes()];
    let mut high_bytes = [0; 4];
    let mut low_bytes = [0; 4];
    for lane in 0..2 {
        let index = lane * 2;
        let mut values = words.map(|bytes| i16::from_le_bytes([bytes[index], bytes[index + 1]]));
        values.sort_unstable();
        let high = values[2].to_le_bytes();
        let low = values[0].to_le_bytes();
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
        0x0001_0001,
        0x7fff_7fff,
        0x8000_8000,
        0x8001_8001,
        0xffff_ffff,
        0x8000_7fff,
        0x7fff_8000,
        0x0001_ffff,
        0xffff_0001,
    ];
    for a in edges {
        for b in edges {
            for c in edges {
                input.extend([a, b, c]);
            }
        }
    }
    for value in 0..65536u32 {
        let a = value | (((value * 40503 + 77) & 0xffff) << 16);
        let b = ((value * 257 + 1) & 0xffff) | (((value * 31337 + 12345) & 0xffff) << 16);
        let c = ((value * 101 + 32768) & 0xffff) | (((value * 173 + 1) & 0xffff) << 16);
        input.extend([a, b, c]);
    }
    let mut state = 0x0003_16e1u32;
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
        let [high, low] = oracle(triple[0], triple[1], triple[2]);
        let base = 4 + index * STRIDE;
        expected[base..base + STRIDE].copy_from_slice(&[
            high,
            low,
            high,
            low,
            0xfffe_fffe,
            0xfff5_fff5,
            3,
            3,
            high,
            low,
            (index * 3 + 3) as u32,
            1,
        ]);
    }
    assert_eq!(
        oracle(0x0001_0001, 0x0001_0001, 0x7fff_8000),
        [0x7fff_0001, 0x0001_8000]
    );
    assert_eq!(
        oracle(0xffff_ffff, 0x0001_0001, 0x0007_0007),
        [0x0007_0007, u32::MAX]
    );
    assert_eq!(
        oracle(0x8000_8000, 0x8000_8000, 0x8000_8000),
        [0x8000_8000; 2]
    );
    assert_eq!(
        oracle(0xffff_ffff, 0xfffd_fffd, 0xfff9_fff9),
        [u32::MAX, 0xfff9_fff9]
    );
    let captured = format!(
        "__device__ unsigned __vimax3_s16x2(bool a, bool b, bool c) {{ return 77u; }}\n\
         __device__ unsigned __vimin3_s16x2(bool a, bool b, bool c) {{ return 88u; }}\n{SOURCE}"
    );
    [("direct", SOURCE.to_owned()), ("captured", captured)]
        .into_iter()
        .map(|(label, source)| {
            let initial = vec![SENTINEL; expected.len()];
            module_case(
                &format!("packed three-way signed min/max {label} selects every halfword with ordered effects"),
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
