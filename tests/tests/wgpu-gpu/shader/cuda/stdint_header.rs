use super::{module_case, ShaderBuffer, ShaderTest};

const SENTINEL: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 7;
    const INPUT: [u32; 12] = [
        0,
        1,
        0x7fff_ffff,
        0x8000_0000,
        0xffff_ffff,
        0x89ab_cdef,
        0x1234_5678,
        17,
        19,
        23,
        29,
        31,
    ];
    let initial = vec![SENTINEL; INPUT.len() * 8 + 8];
    let mut expected = initial.clone();
    for (index, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        expected[4 + index * 8..12 + index * 8].copy_from_slice(&[
            bits,
            bits,
            1,
            2,
            ((bits as i32) >> 31) as u32,
            bits >> 31,
            !bits,
            index as u32 + 1,
        ]);
    }
    vec![module_case(
        "stdint aliases preserve signedness, 32-bit words and guarded tail writes",
        include_str!("../../../../../naga/tests/in/cuda/stdint-header.cu"),
        [4, 1, 1],
        &expected,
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
        [3, 1, 1],
    )]
}
