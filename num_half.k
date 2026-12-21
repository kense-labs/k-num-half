namespace num_half;
import std;
import binary;

struct Half { bits: u16 = 0, inexact: bool = false }

inline fn half_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "overflow"; }
    return "inexact";
}

inline fn to_half(x: f32, exact: bool, out: Half&) -> i64 {
    let raw: i64 = binary::bits_of_f32(x); let sign = (raw >> 16) & 32768; let e = (raw >> 23) & 255; let f = raw & 8388607;
    var bits = 0; var lost = false;
    if e == 255 {
        bits = 31744 + (f >> 13); if f != 0 && bits == 31744 { bits += 512; } lost = (f & 8191) != 0;
    } else if e >= 143 { return 1; }
    else if e < 102 { lost = e != 0 || f != 0; }
    else {
        let shift = if e < 113 { 126 - e } else { 13 };
        let mantissa = if e < 113 { 8388608 + f } else { f };
        let base = if e < 113 { 0 } else { (e - 112) << 10 };
        let divisor = 1 << shift; let rest = mantissa & (divisor - 1); lost = rest != 0; bits = base + (mantissa >> shift);
        if rest * 2 > divisor || (rest * 2 == divisor && (bits & 1) == 1) { bits += 1; }
        if bits >= 31744 { return 1; }
    }
    if lost && exact { return 2; } out.bits = (sign | bits) as! u16; out.inexact = lost; return 0;
}

inline fn from_half(h: u16) -> f32 {
    let raw: i64 = h; let sign = (raw & 32768) << 16; let e = (raw >> 10) & 31; var f = raw & 1023; var bits = 0;
    if e == 31 { bits = 2139095040 + (f << 13); }
    else if e > 0 { bits = ((e + 112) << 23) + (f << 13); }
    else if f != 0 { var exp = 113; while f < 1024 { f <<= 1; exp -= 1; } bits = (exp << 23) + ((f - 1024) << 13); }
    return binary::f32_of_bits((sign | bits) as! u32);
}

inline fn half_is_nan(h: u16) -> bool { return (h & 32767) > 31744; }
inline fn half_is_inf(h: u16) -> bool { return (h & 32767) == 31744; }
inline fn half_is_finite(h: u16) -> bool { return (h & 31744) != 31744; }
inline fn half_neg(h: u16) -> u16 { return h ^ 32768; }
inline fn half_abs(h: u16) -> u16 { return h & 32767; }

inline fn half_add(a: u16, b: u16, exact: bool, out: Half&) -> i64 {
    return to_half(from_half(a) + from_half(b), exact, out);
}

inline fn half_mul(a: u16, b: u16, exact: bool, out: Half&) -> i64 {
    return to_half(from_half(a) * from_half(b), exact, out);
}
