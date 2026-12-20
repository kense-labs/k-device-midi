import std;
import device_midi from "..";

fn main() {
    let note_on: u8[3] = [146, 60, 100]; // 0x92 ch2 middle-C vel 100
    let r = device_midi::decode_message(note_on[..]);
    assert(r.ok && r.kind == 2 && r.channel == 2 && r.data1 == 60 && r.data2 == 100);

    let bad_d: u8[3] = [144, 60, 200];
    let bad = device_midi::decode_message(bad_d[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(device_midi::midi_diagnostic(bad.rc) == "MIDI data byte exceeds 7-bit range (0..127)");
    let short_m: u8[2] = [144, 60];
    let e1a = device_midi::decode_message(short_m[..]);
    assert(!e1a.ok && e1a.rc == 1);
    let cc: u8[3] = [176, 7, 100];
    let r_cc = device_midi::decode_message(cc[..]);
    assert(r_cc.ok && r_cc.kind == 3);
    let unk: u8[3] = [240, 0, 0];
    let e1b = device_midi::decode_message(unk[..]);
    assert(!e1b.ok && e1b.rc == 1);
    print("E2E OK");
}
