#! /usr/bin/bash

function restart() {
    systemctl reboot
}
function shutdown() {
    systemctl poweroff
}
function logout() {
    loginctl kill-user "$USER"
}
function lock(){
    hyprlock
}


"$1"