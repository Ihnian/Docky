import Quickshell
import Quickshell.Io
import QtQuick
import "../Scripts/PowerCommands.sh" as PowerCommands

Item{
    Process {
        id: poweroff
        command: ["bash", Quickshell.shellDir  + "/Scripts/PowerCommands.sh", "shutdown"]
    }
    Process {
        id: reboot
        command: ["bash", Quickshell.shellDir  + "/Scripts/PowerCommands.sh", "restart"]
    }
    Process {
        id: logout
        command: ["bash", "/home/ruru/.config/quickshell/Scripts/PowerCommands.sh", "logout"]
    }
    Process {
        id: lock
        command: ["bash", "/home/ruru/.config/quickshell/Scripts/PowerCommands.sh", "lock"]
    }
    Rectangle{
        implicitWidth: 200
        implicitHeight: 250
        radius: 20
        color: "black"
        anchors {
            bottom: parent.bottom
            right: parent.right
            margins: 20
        }
        Rectangle{
            implicitWidth: 160
            implicitHeight: 40
            color: "#171717"
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                margins: 20
            }
            Text{
                text: "Turn off ⏻"
                color: "White"
                font.pointSize: 15
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    poweroff.running = true
                }
            }
        }
        Rectangle{
            implicitWidth: 160
            implicitHeight: 40
            color: "#171717"
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                margins: 20
                topMargin: 75
            }
            Text{
                text: "Reboot ⟳"
                color: "White"
                font.pointSize: 15
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    reboot.running = true
                }
            }
        }
        Rectangle{
            implicitWidth: 160
            implicitHeight: 40
            color: "#171717"
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                margins: 20
                topMargin: 130
            }
            Text{
                text: "Log out"
                color: "White"
                font.pointSize: 15
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    logout.running = true
                }
            }
        }
        Rectangle{
            implicitWidth: 160
            implicitHeight: 40
            color: "#171717"
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                margins: 20
                topMargin: 185
            }
            Text{
                text: "Lock screen"
                color: "White"
                font.pointSize: 15
                anchors.centerIn: parent
            }
            MouseArea{
                anchors.fill: parent
                onClicked: {
                    lock.running = true
                }
            }
        }
    }
}