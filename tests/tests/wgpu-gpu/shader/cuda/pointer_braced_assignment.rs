use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [[i32; 3]; 8] = [
        [0, 10, 20],
        [1, 11, 21],
        [7, 17, 27],
        [31, 41, 51],
        [99, 109, 119],
        [3, 13, 23],
        [5, 15, 25],
        [9, 19, 29],
    ];
    let initial = vec![GUARD; 4 + INPUT.len() * 28 + 4];
    let mut expected = initial.clone();
    for (lane, [seed, _, z]) in INPUT.into_iter().take(COUNT).enumerate() {
        let seed = seed as u32;
        let selected = 70 + lane as u32;
        let (p, q) = if lane & 1 != 0 {
            (selected, seed + 10)
        } else {
            (seed + 1, selected)
        };
        let row = [
            1,
            1,
            1,
            seed + 1,
            seed + 11,
            21,
            seed + 1,
            p,
            q,
            seed,
            seed + 1,
            selected,
            seed + 10,
            seed + 11,
            seed + 12,
            90 + lane as u32,
            90 + lane as u32,
            seed + 1,
            z as u32,
            lane as u32 + 1,
            seed,
            selected,
            1,
            seed + 1,
            seed,
        ];
        let base = 4 + lane * 28;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "pointer brace assignment preserves origins snapshots and row stride",
        include_str!("../../../../../naga/tests/in/cuda/pointer-braced-assignment-runtime.cu"),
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
