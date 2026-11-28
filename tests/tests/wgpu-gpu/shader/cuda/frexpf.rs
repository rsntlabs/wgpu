use super::ilogbf::exponent_inputs;
use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;

fn split(bits: u32) -> (u32, i32) {
    let value = f32::from_bits(bits);
    if value.is_nan() {
        return (0x7fc0_0000, 0);
    }
    if value == 0.0 || value.is_infinite() {
        return (bits, 0);
    }
    let wide = f64::from(value);
    let exponent = ((wide.to_bits() >> 52) & 0x7ff) as i32 - 1023 + 1;
    let mantissa = (wide * 2f64.powi(-exponent)) as f32;
    assert!((0.5..1.0).contains(&mantissa.abs()));
    (mantissa.to_bits(), exponent)
}

pub(super) fn cases() -> Vec<ShaderTest> {
    let input = exponent_inputs();
    assert_eq!(split(1), (0x3f00_0000, -148));
    assert_eq!(split(0x0080_0000), (0x3f00_0000, -125));
    assert_eq!(split(0x7f7f_ffff), (0x3f7f_ffff, 128));
    let mut expected = vec![SENTINEL; input.len() * 8 + 8];
    for (index, &bits) in input.iter().enumerate() {
        let (mantissa, exponent) = split(bits);
        expected[4 + index * 8..12 + index * 8].copy_from_slice(&[
            mantissa,
            exponent as u32,
            mantissa,
            exponent as u32,
            mantissa,
            index as u32 + 1,
            1,
            exponent as u32,
        ]);
    }
    let initial = vec![SENTINEL; expected.len()];
    let exponents = vec![0x5a5a_5a5ai32; input.len()];
    let count = input.len() as u32;
    let test=module_case("frexpf returns exact signed mantissas and stores exponents once through local and storage pointers",
        include_str!("../../../../../naga/tests/in/cuda/frexpf.cu"),[4,1,1],&expected).module_buffers(vec![
            ShaderBuffer::new(0,wgpu::BufferBindingType::Storage { read_only:true },&input),
            ShaderBuffer::new(1,wgpu::BufferBindingType::Storage { read_only:false },&initial),
            ShaderBuffer::new(2,wgpu::BufferBindingType::Storage { read_only:false },&exponents),
            ShaderBuffer::new(3,wgpu::BufferBindingType::Uniform,&[count,777,888,999]),
        ],1,[count.div_ceil(4)+1,1,1]);
    vec![test]
}
