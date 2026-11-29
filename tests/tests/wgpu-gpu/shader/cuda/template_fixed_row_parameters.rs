use super::{module_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i32; 3]; 8] = [
        [-7, 11, 21],
        [-13, 17, 22],
        [19, 23, -27],
        [-29, 31, 51],
        [37, -41, 119],
        [43, 47, 53],
        [59, 61, 67],
        [71, 73, 79],
    ];
    let initial = vec![GUARD; 4 + INPUT.len() * 8 + 4];
    let mut expected = initial.clone();
    for (lane, [x, _, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = 4 + lane * 8;
        expected[base..base + 6].copy_from_slice(&[
            (z + 7) as u32,
            (z + 11) as u32,
            (x + 3) as u32,
            lane as u32 + 1,
            2,
            3,
        ]);
    }
    vec![module_case(
        "fixed template row parameters adjust outer extent and preserve row strides",
        include_str!("../../../../../naga/tests/in/cuda/template-fixed-row-parameters.cu"),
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
        [2, 1, 1],
    )]
}
