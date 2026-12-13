#!/bin/sh

function set_volume_shown {
    if [[ $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print $3}') == "[MUTED]" ]]; then
        echo ""
    else
        echo " $(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')%"
    fi
}

case $1 in
    "--up")
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%+
	set_volume_shown
        ;;
    "--down")
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 10%-
	set_volume_shown
        ;;
    "--mute")
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
	set_volume_shown
        ;;
    *)
        set_volume_shown
	;;
esac
