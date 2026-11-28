import Quickshell
import Quickshell.Io
import QtQuick
import "Scripts"
Item{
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
        }
        Rectangle{
            implicitWidth: 160
            implicitHeight: 40
            color: "#171717"
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                topMargin: 75
                margins: 20
            }
        }
    }
}