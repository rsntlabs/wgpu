use super::{module_case, ShaderBuffer, ShaderTest};

const GUARD: u32 = 0xdead_beef;

pub(super) fn cases() -> Vec<ShaderTest> {
    const COUNT: usize = 5;
    const INPUT: [u32; 8] = [0, 1, 2, 3, 0xffff_ffff, 0, 1, 0];
    let initial = vec![GUARD; 4 + INPUT.len() * 20 + 4];
    let mut expected = initial.clone();
    for (lane, bits) in INPUT.into_iter().take(COUNT).enumerate() {
        let selected_a = bits & 1 != 0;
        let mut a = [10, 11, 12, 13];
        let mut b = [20, 21, 22, 23];
        let got = if selected_a { 11 } else { 22 };
        let c = if selected_a { 2 } else { 3 };
        if selected_a {
            a[0] = 70 + lane as u32;
        } else {
            b[0] = 70 + lane as u32;
        }
        let captured = [a[0], b[0]];
        if selected_a {
            a[1] += 5;
        } else {
            b[1] += 5;
        }
        let incremented = [a[1], b[1]];
        if selected_a {
            a[1] = 90 + lane as u32;
        } else {
            b[2] = 90 + lane as u32;
        }
        let values = [
            got,
            c,
            captured[0],
            captured[1],
            3,
            u32::from(!selected_a),
            incremented[0],
            incremented[1],
            c,
            a[0],
            a[1],
            a[2],
            a[3],
            b[0],
            b[1],
            b[2],
            b[3],
            1,
            2,
        ];
        let base = 4 + lane * 20;
        expected[base..base + values.len()].copy_from_slice(&values);
    }
    vec![module_case(
        "conditional array base precedes index and captures selected destination",
        include_str!("../../../../../naga/tests/in/cuda/conditional-array-runtime.cu"),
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
