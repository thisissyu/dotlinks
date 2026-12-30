#!/usr/bin/env bash
# Ref: https://github.com/AIboy996/dotfiles/blob/main/sketchybar/items/wechat.sh

main() {
    local label
    label="$(lsappinfo -all list | grep "$1")"
    if [ -z "$label" ]; then
        sketchybar --set "$NAME" label="" drawing=off icon.drawing=off ignore_association=on
        return
    fi
    label="$(echo "$label" | grep -Eo "\"StatusLabel\"=\{ \"label\"=\"?(.*?)\"? \}" | sed 's/\"StatusLabel\"={ \"label\"=\(.*\) }/\1/g' | sed 's/^"//' | sed 's/"$//')"
    if [ -z "$label" ]; then
        # The app is running but has no status text. Keep its icon visible.
        sketchybar --set "$NAME" label="" drawing=on icon.drawing=on ignore_association=on
        return
    fi
    sketchybar --set "$NAME" label="$label" drawing=on icon.drawing=on ignore_association=on
}

if [ "$SENDER" = 'routine' ]; then
    main "$@"
fi
