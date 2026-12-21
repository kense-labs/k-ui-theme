namespace ui_theme;

import std;
import .internal.ui_theme_core;

struct ThemeResult {
    ok:     bool = false,
    rc:     i64  = 0,
    value:  i64  = 0,
    source: i64  = 0,
}

inline fn theme_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown_theme_token"; }
    if rc == 2 { return "negative_override_value"; }
    return "unknown_error";
}

// source: 1=override, 2=dark_theme, 3=light_theme
inline fn resolve_theme(slot: i64, dark: bool, override_val: i64) -> ThemeResult {
    if override_val < 0 {
        return ThemeResult { ok: false, rc: 2, .. };
    }
    let base = ui_theme_core::default_token(slot, dark);
    if base < 0 {
        return ThemeResult { ok: false, rc: 1, .. };
    }
    if override_val > 0 {
        return ThemeResult { ok: true, rc: 0, value: override_val, source: 1 };
    }
    let src = if dark { 2 } else { 3 };
    return ThemeResult { ok: true, rc: 0, value: base, source: src };
}
