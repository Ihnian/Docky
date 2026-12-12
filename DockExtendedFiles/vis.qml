import QtQuick
import Quickshell

PanelWindow {
    id: vis

    implicitWidth: 360
    implicitHeight: 100
    color: "transparent"

    Rectangle {
        anchors.fill: parent
        anchors.margins: 8
        radius: 16
        color: "#1C1B1F"

        Row {
            anchors.fill: parent
            anchors.margins: 14
            spacing: 3

            Repeater {
                model:Cava.barLevels

                Item {
                    id: barCon
                    width: (parent.width - (parent.spacing * (Cava.barCount - 1))) / Cava.barCount
                    height: parent.height

                    Rectangle {
                        anchors.bottom: parent.bottom
                        width: parent.width
                        height: Math.max(width, parent.height * modelData)
                        radius: width / 2
                        color: "#D0BCFF"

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
}