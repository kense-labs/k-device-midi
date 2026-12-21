namespace device_midi_core;

import std;

// 1=NoteOff(0x80), 2=NoteOn(0x90), 3=CC(0xB0), 0=unsupported
inline fn status_kind(status: i64) -> i64 {
    let hi = status & 240;
    if hi == 128 { return 1; }
    if hi == 144 { return 2; }
    if hi == 176 { return 3; }
    return 0;
}
