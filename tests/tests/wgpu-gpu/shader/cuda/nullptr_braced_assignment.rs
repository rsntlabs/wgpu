use super::{module_case, ShaderBuffer, ShaderTest};
const GUARD: u32 = 0xdead_beef;
pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 99, 3, 5, 11];
    let initial = vec![GUARD; 4 + INPUT.len() * 20 + 4];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let seed = bits & 1;
        let row = [
            1,
            1,
            1,
            1,
            21,
            1,
            1 - seed,
            seed,
            1 - seed,
            1,
            2,
            1,
            1,
            3,
            1,
        ];
        let base = 4 + lane * 20;
        expected[base..base + row.len()].copy_from_slice(&row);
    }
    vec![module_case(
        "nullptr brace assignment retains erased RHS before selected LHS effects",
        include_str!("../../../../../naga/tests/in/cuda/nullptr-braced-assignment-runtime.cu"),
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
