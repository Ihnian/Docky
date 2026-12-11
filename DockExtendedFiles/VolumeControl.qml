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
                top: parent.top
                right: parent.right
                margins: 20
            }
            Text{
                color: "white"
                text: "test"
                anchors{
                    centerIn: parent
                }
            }
        }
    }
}