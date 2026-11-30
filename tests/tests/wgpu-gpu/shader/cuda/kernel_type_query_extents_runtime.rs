use super::{module_entry_case, ShaderBuffer, ShaderTest};

const GUARD: i32 = 0x5a5a_5a5a;
const PLANES: usize = 8;
const COUNT: usize = 5;

fn case<T: bytemuck::Pod, const OUTER: usize, const INNER: usize>(
    entry: &str,
    seed: impl Fn(i32) -> T,
    sample: impl Fn(T) -> i32,
) -> ShaderTest {
    let input: [[[[T; 3]; INNER]; OUTER]; PLANES] = std::array::from_fn(|plane| {
        std::array::from_fn(|slice| {
            std::array::from_fn(|row| {
                let row = (plane * OUTER + slice) * INNER + row;
                std::array::from_fn(|column| seed((row * 3 + column) as i32 - 170))
            })
        })
    });
    let initial = [GUARD; (1 + PLANES * 3 + 1) * 2];
    let mut expected = initial;
    let slice_bytes = (INNER * 3 * std::mem::size_of::<T>()) as i32;
    for (lane, plane) in input.iter().take(COUNT).enumerate() {
        let base = (1 + lane * 3) * 2;
        expected[base..base + 4].copy_from_slice(&[
            sample(plane[OUTER - 1][INNER - 1][2]),
            lane as i32 + 1,
            OUTER as i32 * slice_bytes,
            slice_bytes,
        ]);
    }
    module_entry_case(
        "kernel type queries preserve typed plane and slice strides",
        include_str!("../../../../../naga/tests/in/cuda/kernel-type-query-extents-runtime.cu"),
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
        case::<i32, 1, 1>("query_extent_rows<int>", |value| value, |value| value),
        case::<[f32; 2], 2, 2>(
            "query_extent_rows<float2>",
            |value| [value as f32 * 0.25, value as f32 * 0.75 + 3.0],
            |[x, y]| (x + y) as i32,
        ),
    ]
}
