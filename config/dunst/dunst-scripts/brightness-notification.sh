#!/bin/sh
# Requires a nerd font to be installed for icons

brightness=$(brightnessctl --machine-readable | cut --delimiter "," --fields 4)

dunstify -u low "󰃠 ${brightness}" --stack-tag=brightness -h int:value:${brightness}
