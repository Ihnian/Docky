import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls

Item {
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

                            Behavior on height {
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
            color: "transparent"
            implicitHeight: 80
            implicitWidth: 130
            radius: 20
            anchors {
                top: parent.top
                right: parent.right
                topMargin: 55
                margins: 20
            }
        }
    }
}