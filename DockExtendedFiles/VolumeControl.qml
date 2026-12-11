import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls

Item {
    Rectangle{
        color: "black"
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
        Slider{
            id: slider1
            from: 1
            value: 25
            to: 150
        }
        Text{
            color: "white"
            text: parseInt(slider1.value)
        }
    }
}