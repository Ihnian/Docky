import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls

Item {
    Rectangle{
        id: root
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
            id: cava
            color: "#333333"
            implicitHeight: 80
            implicitWidth: 280
            radius: 20
            anchors {
                bottom: parent.bottom
                left: parent.left
                
                margins: 10
            }
            Text{
                anchors.centerIn: parent
                text: "test"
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