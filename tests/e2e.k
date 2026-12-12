import std;
import io_bits from "..";
fn main() {
    let src = "\x01\x23\x45\x67\x89\xab\xcd\xef";
    for mode in 2 { for mask in 128 {
        var r = io_bits::Reader { lsb: mode == 1, .. }; var start = 0; var value: u64 = 0;
        for i in 8 {
            if i != 7 && (mask & (1 << i)) == 0 { continue; }
            var pos = 0; assert(io_bits::take_bits(r, "", pos, 64, false, value) == 0);
            let rc = io_bits::take_bits(r, src[start..i + 1], pos, 64, i == 7, value);
            assert(pos == i + 1 - start && rc == (if i == 7 { 1 } else { 0 })); start = i + 1;
        }
        let expected: u64 = if mode == 0 { 0x0123456789abcdef } else { 0xefcdab8967452301 };
        assert(value == expected);
    } }
    var r = io_bits::Reader { .. }; var p = 0; var n: u64 = 0;
    assert(io_bits::take_bits(r, "\xb6", p, 3, true, n) == 1 && n == 5 && r.left == 5);
    p = 0; assert(io_bits::take_bits(r, "", p, 7, false, n) == 0 && r.filled == 5);
    assert(io_bits::bits_diagnostic(io_bits::take_bits(r, "", p, 4, false, n)) == "pending width mismatch");
    assert(io_bits::take_bits(r, "", p, 7, true, n) == -3 && n == 5 && r.filled == 5);
    assert(io_bits::take_bits(r, "\x80", p, 7, true, n) == 1 && n == 90 && r.left == 6);
    print("E2E OK");
}
