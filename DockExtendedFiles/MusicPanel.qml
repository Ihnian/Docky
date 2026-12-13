import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls

Item {
    Process {
        id: playPause
        command: ["bash", "/home/ruru/.config/quickshell/Scripts/AudioControll.sh", "PlayPause"]
    }
    Process {
        id: previous
        command: ["bash", "/home/ruru/.config/quickshell/Scripts/AudioControll.sh", "Previous"]
    }
    Process {
        id: next
        command: ["bash", "/home/ruru/.config/quickshell/Scripts/AudioControll.sh", "Next"]
    }
    id: root
    implicitWidth: 300
    implicitHeight: 240
    Rectangle{
        id: rootBox
        color: "#BDBDBD"
        implicitWidth: 300
        implicitHeight: 240
        radius: 20
        anchors {
            bottom: parent.bottom
            left: parent.left
            leftMargin: 60
            bottomMargin: 10
            margins: 10
        }
        Rectangle{
            id: swap
            color: "#333333"
            implicitHeight: 30
            implicitWidth: 280
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                left: parent.left
                margins: 10
            }
        }
        Rectangle{
            id: icon
            color: "#333333"
            implicitHeight: 90
            implicitWidth: 280
            radius: 20
            anchors {
                top: parent.top
                left: parent.left
                topMargin: 50
                margins: 10
            }
        }
        Rectangle{
            anchors.margins: 8
            color: "#333333"
            implicitHeight: 80
            implicitWidth: 280
            anchors{
                bottom: parent.bottom
                left: parent.left

                margins: 10
            }
            radius: 20

            Row {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 3

                Repeater {
                    model: Cava.barLevels

                    Item{
                        id: barCons
                        width: (parent.width - (parent.spacing * (Cava.barCount - 1))) / Cava.barCount
                        height: parent.height

                        Rectangle {
                            anchors.bottom: parent.bottom
                            width: parent.width
                            height: Math.max(width, parent.height * modelData)
                            radius: width / 2
                            color: "white"

                            Behavior on implicitHeight{
                                NumberAnimation {
                                    duration: 50
                                    easing.type: Easing.OutQuad
                                }
                            }
                        }
                    }
                }
            }
        }
        Rectangle{
            id: buttons
            color: "yellow"
            implicitHeight: 80
            implicitWidth: 130
            radius: 20
            anchors {
                top: parent.top
                right: parent.right
                topMargin: 55
                margins: 20
            }
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    top: parent.top
                    right: parent.right
                    topMargin: 55
                    margins: 20
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        playPause.running = true
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "▶"
                    font.pointSize: 15
                }
            }
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    top: parent.top
                    left: parent.left
                    topMargin: 55
                    margins: 20
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        next.running = true
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "⏭"
                    font.pointSize: 15
                }
            }
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    bottom: parent.bottom
                    left: parent.left
                    topMargin: 55
                    margins: 20
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        previous.running = true
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "⏮"
                    font.pointSize: 15
                }
            }
        }
    }
}