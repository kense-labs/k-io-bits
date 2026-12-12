namespace io_bits;
import std;
struct Reader { byte: u8 = 0, left: i64 = 0, word: u64 = 0, filled: i64 = 0, target: i64 = 0, lsb: bool = false, }
fn bits_diagnostic(rc: i64) -> const u8[:] {
    if rc == -1 { return "invalid width or cursor"; } if rc == -2 { return "pending width mismatch"; } if rc == -3 { return "truncated"; } if rc == 0 { return "need input"; } return "ok";
}
fn take_bits(r: Reader&, src: const u8[:], pos: i64&, n: i64, eof: bool, out: u64&) -> i64 {
    if n < 1 || n > 64 || pos < 0 || pos > src.len || r.left < 0 || r.left > 8 || r.filled < 0 || r.filled >= 64 { return -1; }
    if r.target != 0 && n != r.target { return -2; }
    var state = r; var p = pos; state.target = n;
    while state.filled < n {
        if state.left == 0 {
            if p == src.len { if eof { return -3; } r = state; pos = p; return 0; }
            state.byte = src[p]; p += 1; state.left = 8;
        }
        let index = if state.lsb { 8 - state.left } else { state.left - 1 };
        let digit = ((state.byte >> index) & 1) as u64;
        if state.lsb { state.word |= digit << state.filled; } else { state.word = (state.word << 1) | digit; }
        state.left -= 1; state.filled += 1;
    }
    out = state.word; state.word = 0; state.target = 0; state.filled = 0; r = state; pos = p; return 1;
}
