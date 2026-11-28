use super::ilogbf::exponent_inputs;
use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;

fn parts(bits: u32) -> (u32, u32) {
    let value = f32::from_bits(bits);
    if value.is_nan() {
        return (0x7fc0_0000, 0x7fc0_0000);
    }
    if value.is_infinite() {
        return (bits & 0x8000_0000, bits);
    }
    let whole = f64::from(value).trunc();
    let fractional = (f64::from(value) - whole) as f32;
    (
        (fractional.to_bits() & 0x7fff_ffff) | (bits & 0x8000_0000),
        (((whole as f32).to_bits()) & 0x7fff_ffff) | (bits & 0x8000_0000),
    )
}

pub(super) fn cases() -> Vec<ShaderTest> {
    let mut input = exponent_inputs();
    input.extend([
        0x3e80_0000,
        0xbe80_0000,
        0x3fe0_0000,
        0xbfe0_0000,
        0x4aff_ffff,
        0xcaff_ffff,
        0x4b00_0000,
        0xcb00_0000,
    ]);
    assert_eq!(parts(0xbf80_0000), (0x8000_0000, 0xbf80_0000));
    assert_eq!(parts(1), (1, 0));
    assert_eq!(parts(0xff80_0000), (0x8000_0000, 0xff80_0000));
    let mut expected = vec![SENTINEL; input.len() * 8 + 8];
    for (index, &bits) in input.iter().enumerate() {
        let (fraction, whole) = parts(bits);
        let base = 4 + index * 8;
        expected[base..base + 8].copy_from_slice(&[
            fraction,
            whole,
            fraction,
            whole,
            fraction,
            whole,
            ((base + 6) as f32).to_bits(),
            1.0f32.to_bits(),
        ]);
    }
    let initial = vec![SENTINEL; expected.len()];
    let count = input.len() as u32;
    let test=module_case("modff splits exact signed integral and fractional parts before aliasing stores and once-only pointer effects",
        include_str!("../../../../../naga/tests/in/cuda/modff.cu"),[4,1,1],&expected).module_buffers(vec![
            ShaderBuffer::new(0,wgpu::BufferBindingType::Storage { read_only:true },&input),
            ShaderBuffer::new(1,wgpu::BufferBindingType::Storage { read_only:false },&initial),
            ShaderBuffer::new(2,wgpu::BufferBindingType::Uniform,&[count,777,888,999]),
        ],1,[count.div_ceil(4)+1,1,1]);
    vec![test]
}
