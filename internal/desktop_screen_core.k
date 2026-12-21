namespace desktop_screen_core;

inline fn in_display(x: i64, y: i64, w: i64, h: i64, dw: i64, dh: i64) -> bool {
    return x >= 0 && y >= 0 && w > 0 && h > 0 && (x + w) <= dw && (y + h) <= dh;
}
