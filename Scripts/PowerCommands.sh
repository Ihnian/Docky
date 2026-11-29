#! /usr/bin/bash

function logout() {
    loginctl kill-user "$USER"
}

"$1"