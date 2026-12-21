namespace device_midi;

import std;
import .internal.device_midi_core;

struct MidiMessage {
    ok:      bool = false,
    rc:      i64  = 0,
    kind:    i64  = 0,
    channel: i64  = 0,
    data1:   i64  = 0,
    data2:   i64  = 0,
}

inline fn midi_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid MIDI message length or status byte"; }
    return "MIDI data byte exceeds 7-bit range (0..127)";
}

inline fn decode_message(msg: const u8[:]) -> MidiMessage {
    if msg.len != 3 {
        return MidiMessage { ok: false, rc: 1, .. };
    }
    let st: i64 = msg[0];
    let k = device_midi_core::status_kind(st);
    if k == 0 {
        return MidiMessage { ok: false, rc: 1, .. };
    }
    let d1: i64 = msg[1];
    let d2: i64 = msg[2];
    if d1 >= 128 || d2 >= 128 {
        return MidiMessage { ok: false, rc: 2, .. };
    }
    return MidiMessage { ok: true, rc: 0, kind: k, channel: st & 15, data1: d1, data2: d2 };
}
