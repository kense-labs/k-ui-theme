namespace ui_theme_core;

inline fn default_token(slot: i64, dark: bool) -> i64 {
    if slot == 0 { return if dark { 18 } else { 245 }; }
    if slot == 1 { return if dark { 240 } else { 24 }; }
    if slot == 2 { return if dark { 96 } else { 48 }; }
    return -1;
}
