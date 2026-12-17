#!/bin/bash

THUMB="/tmp/hyde-mpris"
ART_INFO="${THUMB}.inf"

cleanup() {
    rm -f "${THUMB}"* "${ART_INFO}"
}

fetch_thumb() {
    # Get album art URL
    artUrl=$(playerctl metadata --format '{{mpris:artUrl}}' 2>/dev/null)
    [[ -z "$artUrl" ]] && { cleanup; exit 1; }

    # Skip processing if the URL hasn't changed
    if [[ -f "$ART_INFO" && "$(cat "$ART_INFO")" == "$artUrl" ]]; then
        return 0
    fi
    echo "$artUrl" > "$ART_INFO"

    # Download album art
    if [[ "$artUrl" == file://* ]]; then
        local local_path="${artUrl#file://}"
        if [[ -f "$local_path" ]]; then
            cp "$local_path" "${THUMB}.png"
        fi
    else
        curl -sS "$artUrl" -o "${THUMB}.png" || exit 1
    fi

    # Compress the image
    if command -v magick &>/dev/null; then
        magick "${THUMB}.png" -quality 50 "${THUMB}.png"
    fi

    # Notify hyprlock to refresh
    pkill -USR2 hyprlock 2>/dev/null
}

# Run fetch_thumb
fetch_thumb