use super::{module_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 24 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let selected_left = seed & 1 != 0;
        let row = [
            0,
            1,
            0,
            7,
            0,
            seed + 3,
            0,
            3,
            2,
            91,
            1,
            93,
            94,
            11,
            7,
            if selected_left { 19 } else { 11 },
            if selected_left { 7 } else { 19 },
            u32::from(selected_left),
            1,
            1,
        ];
        let base = 4 + lane * 24;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "scalar braced assignment preserves narrowing-free resets and RHS ordering",
        include_str!("../../../../../naga/tests/in/cuda/scalar-braced-assignment-runtime.cu"),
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
