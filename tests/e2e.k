import std;
import desktop_screen from "..";

fn main() {
    let r = desktop_screen::capture_region(true, 10, 20, 100, 50, 1920, 1080);
    assert(r.ok && r.rgba_bytes == 20000);

    let denied = desktop_screen::capture_region(false, 0, 0, 10, 10, 100, 100);
    assert(!denied.ok && denied.rc == 1);
    assert(desktop_screen::screen_diagnostic(denied.rc) == "screen_capture_permission_denied");

    let oob = desktop_screen::capture_region(true, 90, 0, 20, 10, 100, 100);
    assert(!oob.ok && oob.rc == 2);
    assert(desktop_screen::screen_diagnostic(0) == "ok");
    assert(desktop_screen::screen_diagnostic(1) == "screen_capture_permission_denied");
    assert(desktop_screen::screen_diagnostic(2) == "capture_region_out_of_display");
    assert(desktop_screen::screen_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
