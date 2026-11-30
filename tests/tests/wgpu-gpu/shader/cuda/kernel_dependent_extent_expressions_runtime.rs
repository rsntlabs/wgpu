use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0x5a5a_5a5a;
const PLANES: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod + std::fmt::Debug + PartialEq, const OUTER: usize, const INNER: usize>(
    entry: &str,
    guard: T,
    seed: impl Fn(i32) -> T,
    cast: impl Fn(i32) -> T,
) -> ShaderTest {
    let input: [[[[T; 3]; INNER]; OUTER]; PLANES] = std::array::from_fn(|plane| {
        std::array::from_fn(|slice| {
            std::array::from_fn(|row| {
                let row = (plane * OUTER + slice) * INNER + row;
                std::array::from_fn(|column| seed((row * 3 + column) as i32 - 170))
            })
        })
    });
    let initial = [guard; (1 + PLANES * 3 + 1) * 2];
    let mut expected = initial;
    for (lane, plane) in input.iter().take(COUNT).enumerate() {
        let base = (1 + lane * 3) * 2;
        expected[base..base + 4].copy_from_slice(&[
            plane[OUTER - 1][INNER - 1][2],
            cast(lane as i32 + 1),
            cast((OUTER * INNER * 12) as i32),
            cast((INNER * 12) as i32),
        ]);
    }
    module_entry_case(
        "kernel extent arithmetic preserves plane and slice strides",
        include_str!(
            "../../../../../naga/tests/in/cuda/kernel-dependent-extent-expressions-runtime.cu"
        ),
        [4, 1, 1],
        entry,
        &expected,
    )
    .module_buffers(
        vec![
            ShaderBuffer::new(
                0,
                wgpu::BufferBindingType::Storage { read_only: true },
                &input,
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
    )
}

pub(super) fn cases() -> Vec<ShaderTest> {
    vec![
        case::<i32, 8, 1>(
            "extent_expr_rows<int,3,2>",
            GUARD as i32,
            |value| value,
            |value| value,
        ),
        case::<f32, 5, 3>(
            "extent_expr_rows<float,4,1>",
            f32::from_bits(GUARD),
            |value| value as f32 * 0.25,
            |value| value as f32,
        ),
    ]
}
