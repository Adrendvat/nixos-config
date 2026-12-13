#!/bin/sh
# Requires a nerd font to be installed for icons

sleep 0.03

function get_volume_with_icon {
    if [[ $(pamixer --get-volume-human) == "muted" ]]; then
        echo ""
    else
        echo " $(pamixer --get-volume-human)"
    fi
}

function get_volume {
    echo $(pamixer --get-volume-human)
}

volume=$(get_volume)
volumeWithIcon=$(get_volume_with_icon)

dunstify -u low "$volumeWithIcon" --stack-tag=volume -h int:value:$volume 
