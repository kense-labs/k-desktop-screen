namespace desktop_screen;

import std;
import .internal.desktop_screen_core;

struct CaptureResult {
    ok:         bool = false,
    rc:         i64  = 0,
    rgba_bytes: i64  = 0,
}

inline fn screen_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "screen_capture_permission_denied"; }
    if rc == 2 { return "capture_region_out_of_display"; }
    return "unknown_error";
}

inline fn capture_region(permitted: bool, x: i64, y: i64, w: i64, h: i64, disp_w: i64, disp_h: i64) -> CaptureResult {
    if !permitted {
        return CaptureResult { ok: false, rc: 1, .. };
    }
    if disp_w <= 0 || disp_h <= 0 || !desktop_screen_core::in_display(x, y, w, h, disp_w, disp_h) {
        return CaptureResult { ok: false, rc: 2, .. };
    }
    return CaptureResult { ok: true, rc: 0, rgba_bytes: w * h * 4 };
}
