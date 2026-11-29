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
    let initial = vec![GUARD; 4 + INPUT.len() * 16 + 4];
    let mut expected = initial.clone();
    for (lane, [x, _, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let base = 4 + lane * 16;
        let selected = 70 + lane as u32;
        let (left, right) = if lane & 1 != 0 {
            (selected, (x + 11) as u32)
        } else {
            ((x + 1) as u32, selected)
        };
        expected[base..base + 10].copy_from_slice(&[
            (x + 5) as u32,
            (x + 15) as u32,
            (x + 2) as u32,
            1,
            (x + 3) as u32,
            left,
            right,
            z as u32,
            1,
            x as u32,
        ]);
    }
    vec![module_case(
        "grouped row pointers preserve origins and row-unit offsets",
        include_str!("../../../../../naga/tests/in/cuda/grouped-row-pointers-runtime.cu"),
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
