#! /usr/bin/bash

function PlayPause() {
    playerctl play-pause
}
function Next() {
    playerctl next
}
function Previous() {
    playerctl previous
}
"$1"