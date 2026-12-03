WINDOW_DATA=$(niri msg --json focused-window 2>/dev/null)

if [ -z "$WINDOW_DATA" ] || [ "$WINDOW_DATA" == "null" ]; then
    exit 0
fi

IS_FLOATING=$(echo "$WINDOW_DATA" | jq -r '.is_floating')

if [ "$IS_FLOATING" == "true" ]; then
    niri msg action toggle-window-floating
    niri msg action set-column-width 50%
else
    niri msg action toggle-window-floating
    niri msg action set-window-width 50%
    niri msg action set-window-height 66%
    niri msg action center-column
fi
