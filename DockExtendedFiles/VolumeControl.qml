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
        Rectangle{
            color: "#171717"
            implicitHeight: 30
            implicitWidth: 140
            radius: 50
            anchors {
                bottom: parent.top
                left: parent.left
            }
        }
        Slider{
            from: 1
            value: 25
            to: 150
            Text{
                color: "white"
                text: parseInt(parent.value)
            }
        }
    }
}