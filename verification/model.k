import std;
import io_bits from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var k = 0;
    for mode in 2 { for size in 3 { for n in 19 { for cut in size + 1 {
        var r = io_bits::Reader { lsb: mode == 1, .. }; let data = "\xb3\x4d"; var v: u64 = 99999; var pos = 0;
        var rc = io_bits::take_bits(r, data[0..cut], pos, n, false, v); var consumed = pos;
        if rc == 0 { pos = 0; rc = io_bits::take_bits(r, data[cut..size], pos, n, true, v); consumed += pos; }
        let want = n >= 1 && n <= size * 8; var ok = v == 99999;
        if want { let divisor = 1 << (16 - n); let expected = if mode == 0 { 45901 / divisor } else { 19891 % (1 << n) };
            ok = v == (expected as u64) && consumed == (n + 7) / 8 && r.left == consumed * 8 - n; }
        law(k, want, rc == 1, ok); k += 1;
    } } } }
}
