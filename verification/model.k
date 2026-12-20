import std;
import device_midi from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let sts: u8[4] = [112, 128, 145, 178];
    let ds:  u8[3] = [0, 127, 128];
    for si in 0..4 {
        for i1 in 0..3 {
            for i2 in 0..3 {
                let buf: u8[3] = [sts[si], ds[i1], ds[i2]];
                let exp = si >= 1 && i1 < 2 && i2 < 2;
                let r = device_midi::decode_message(buf[..]);
                let post = if exp { r.rc == 0 && r.kind == si && r.channel == (si - 1) } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
