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
    print("E2E OK");
}
