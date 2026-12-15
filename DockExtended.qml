//@ pragma UseQApplication
import Quickshell
import Quickshell.Io
import QtQuick
import "DockExtendedFiles"

PanelWindow {
    id: dockExtended
    exclusionMode: ExclusionMode.Ignore

    anchors {
        top: true
    }
    implicitHeight: 400
    implicitWidth: 600
    color: "transparent"

    signal close()

    HoverHandler{
        onHoveredChanged: {
            if (!hovered && !trayApps.isVisible) {
                dockExtended.close()
            }
        }
    }
    
    Item {
        anchors.fill: parent
        Rectangle {

            color: "#FFFFFF"
            implicitWidth: 600
            implicitHeight: 400
            
            bottomLeftRadius: 20
            bottomRightRadius: 20
        }
        Clock{
            anchors {
                top: parent.top
                right: parent.right
                margins: 10
            }
        }
        PowerMenu{
            anchors {
                bottom: parent.bottom
                right: parent.right
            }
        }
        TrayApps{
            id: trayApps
            anchors {
                top: parent.top
                left: parent.left
                margins: 10
            }
        }
        MusicPanel{
            anchors {
                bottom: parent.bottom
                top: parent.top
                left: parent.left
                right: parent.right
                margins: 10
            }
        }
        Rectangle {
            color : "#333333"
            implicitWidth: 50
            anchors {
                top: parent.top
                left: parent.left
                bottom: parent.bottom
                margins: 10
            }
            radius : 20
            Text {
                text: "⬅"
                font.pointSize: 35
                color: "white"
                anchors.centerIn: parent
            }
        }
    }

}