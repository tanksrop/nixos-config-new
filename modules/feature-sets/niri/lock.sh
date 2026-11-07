#!/usr/bin/env bash
# Lock screen script that fetches the current awww wallpaper and passes it to hyprlock.

set -euo pipefail

# ── Get the current wallpaper from awww ─────────────────────
WALLPAPER=""
if command -v awww &>/dev/null; then
    WALLPAPER=$(awww query -j 2>/dev/null \
        | jq -r '.[] | .[].displaying.image // empty' \
        | head -n1)
    [[ -z "$WALLPAPER" || "$WALLPAPER" == "null" ]] && WALLPAPER=""
fi

# Use screenshot as fallback
[[ -z "$WALLPAPER" ]] && WALLPAPER="screenshot"

# ── Fetch album art from playerctl ──────────────────────────
ARTFILE=$(mktemp /tmp/hyprlock-art-XXXXXX.png)

fetch_album_art() {
    local art_url
    art_url=$(playerctl --error-mode=none metadata mpris:artUrl 2>/dev/null || true)
    if [[ -n "$art_url" && "$art_url" != "null" ]]; then
        curl -s -o "$ARTFILE" "$art_url" 2>/dev/null || true
    else
        # Clear the file so hyprlock shows nothing
        truncate -s 0 "$ARTFILE"
    fi
}

fetch_album_art

# ── Generate hyprlock config ────────────────────────────────
HYPRLOCK_CONF=$(mktemp)
trap 'rm -f "$HYPRLOCK_CONF" "$ARTFILE"' EXIT

cat > "$HYPRLOCK_CONF" <<EOF
# ── Lock screen ─────────────────────────────────────────────
background {
    monitor =
    path = ${WALLPAPER}
    blur_passes = 0
    contrast = 0.8916
    brightness = 0.7172
    vibrancy = 0.1696
    vibrancy_darkness = 0
}

general {
    no_background_image = false
    disable_loading_bar = true
    grace = 0
    hide_cursor = true
}

# ── Hours ───────────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(date +\"%H\")"
    color = #cba6f7
    shadow_size = 3
    shadow_color = rgb(0,0,0)
    shadow_boost = 1.2
    font_size = 150
    font_family = "JetBrains Mono"
    position = 0, -250
    halign = center
    valign = top
    zindex = 5
}

# ── User greeting ───────────────────────────────────────────
label {
    monitor =
    text = cmd[update:60000] echo "<i>Hi \$USER</i>"
    color = #a6adc8
    font_size = 17
    font_family = "JetBrains Mono"
    position = 0, -90
    halign = center
    valign = center
}

# ── Minutes ─────────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(date +\"%M\")"
    color = #89b4fa
    font_size = 150
    font_family = "JetBrains Mono"
    position = 0, -420
    halign = center
    valign = top
    zindex = 5
}

# ── Music display background ────────────────────────────────
shape {
    monitor =
    size = 380, 90
    color = #1e1e2ecc
    rounding = 12
    rotate = 0
    position = 0, -240
    halign = center
    valign = center
    zindex = 1
}

# ── Music Album Art ─────────────────────────────────────────
image {
    monitor =
    path = ${ARTFILE}
    size = 80
    rounding = 6
    rotate = 0
    reload_time = 10
    reload_cmd = playerctl --error-mode=none metadata mpris:artUrl 2>/dev/null | xargs -I{} curl -s -o ${ARTFILE} {} 2>/dev/null || true
    position = -170, -240
    halign = center
    valign = center
    zindex = 5
}

# ── Music Title ─────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(playerctl --error-mode=none metadata title 2>/dev/null || echo "")"
    color = #cdd6f4
    font_size = 13
    font_family = "JetBrains Mono"
    position = 140, -268
    halign = left
    valign = center
    zindex = 5
}

# ── Music Artist ────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(playerctl --error-mode=none metadata artist 2>/dev/null || echo "")"
    color = #a6adc8
    font_size = 11
    font_family = "JetBrains Mono"
    position = 140, -250
    halign = left
    valign = center
    zindex = 5
}

# ── Music Album ─────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(playerctl --error-mode=none metadata album 2>/dev/null || echo "")"
    color = #7f849c
    font_size = 10
    font_family = "JetBrains Mono"
    position = 140, -235
    halign = left
    valign = center
    zindex = 5
}

# ── Music Status (play/pause indicator) ─────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(playerctl status 2>/dev/null | sed -e 's/PLAYING/playing/;s/PAUSED/paused/;s/Stopped//')"
    color = #a6e3a1
    font_size = 10
    font_family = "JetBrains Mono"
    position = 140, -218
    halign = left
    valign = center
    zindex = 5
}

# ── Input field ─────────────────────────────────────────────
input-field {
    monitor =
    size = 250, 60
    outline_thickness = 0
    dots_size = 0.1
    dots_spacing = 1
    dots_center = true
    outer_color = #45475a
    inner_color = #1e1e2eee
    font_color = #cdd6f4
    fade_on_empty = true
    placeholder_text = <i>Password...</i>
    hide_input = false
    position = 0, -350
    halign = center
    valign = center
    zindex = 20
}

# ── Date ────────────────────────────────────────────────────
label {
    monitor =
    text = cmd[update:1000] echo "\$(date +\"%d %b %A\")"
    color = #7f849c
    font_size = 14
    font_family = "JetBrains Mono"
    position = 0, 50
    halign = center
    valign = center
    zindex = 5
}
EOF

exec hyprlock --config "$HYPRLOCK_CONF"
