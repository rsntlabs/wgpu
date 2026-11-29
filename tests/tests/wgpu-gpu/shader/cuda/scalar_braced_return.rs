use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 7, 31, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 20 + 4];
    let mut expected = initial.clone();
    for (lane, seed) in INPUT.into_iter().take(COUNT).enumerate() {
        let take = seed & 1 != 0;
        let after_branch = if take { 2 } else { 1 };
        let row = [
            0,
            0,
            0,
            0,
            1,
            1,
            if take { 2 } else { 0 },
            after_branch,
            seed,
            seed,
            3,
            u32::from(take),
            after_branch + 1,
            after_branch + 1,
            7,
            1,
        ];
        let base = 4 + lane * 20;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "scalar brace returns preserve copy-list zeros and expanded effects",
        include_str!("../../../../../naga/tests/in/cuda/scalar-braced-return-runtime.cu"),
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
