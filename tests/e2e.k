import std;
import num_half from "..";
import binary;
fn main() {
    var out = num_half::Half { .. };
    for i in 65536 { let x = num_half::from_half(i as u16); assert(num_half::to_half(x, true, out) == 0 && out.bits == i && !out.inexact); }
    assert(num_half::from_half(1) == 0.000000059604644775390625 && num_half::from_half(31743) == 65504.0);
    assert(num_half::to_half(1.00048828125, false, out) == 0 && out.bits == 15360 && out.inexact);
    assert(num_half::half_diagnostic(num_half::to_half(65520.0, false, out)) == "overflow" && out.bits == 15360);
    assert(num_half::to_half(binary::f32_of_bits(1), true, out) == 2 && out.bits == 15360);
    var b = num_half::Half { .. }; assert(num_half::to_half(-0.0, true, b) == 0 && b.bits == 32768 && out.bits == 15360);
    print("E2E OK");
}
