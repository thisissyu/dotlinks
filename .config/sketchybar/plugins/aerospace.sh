#!/usr/bin/env bash

main() {
    local workspace="$1"
    local focused_workspace="${FOCUSED_WORKSPACE:-}"
    local window_count

    if [ -z "$focused_workspace" ]; then
        focused_workspace="$(aerospace list-workspaces --focused)"
    fi

    window_count="$(aerospace list-windows --workspace "$workspace" --count 2>/dev/null || echo 0)"

    if [ "$workspace" = "$focused_workspace" ]; then
        sketchybar --set "$NAME" label="$workspace" drawing=on background.drawing=on ignore_association=on
    elif [ "${window_count:-0}" -gt 0 ] 2>/dev/null; then
        sketchybar --set "$NAME" label="$workspace" drawing=on background.drawing=off ignore_association=on
    else
        sketchybar --set "$NAME" label="$workspace" drawing=off background.drawing=off ignore_association=on
    fi
}

if [ "$SENDER" = aerospace_workspace_change ] || [ "$SENDER" = aerospace_focus_change ]; then
    main "$@"
fi
