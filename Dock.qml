import Quickshell
import Quickshell.Io
import QtQuick

PanelWindow {
    exclusionMode: hoverHandler.hovered ? ExclusionMode.Auto : ExclusionMode.Ignore
    anchors {
        top: true
    }
    implicitHeight: hoverHandler.hovered ? 30 : 10 
    implicitWidth: 150
    color: "transparent"
    HoverHandler{
        id: hoverHandler
    }

    Item {
        Rectangle {

            color: "#171717"
            implicitWidth: 150
            implicitHeight: hoverHandler.hovered ? 30 : 10 
            
            bottomLeftRadius: 20
            bottomRightRadius: 20
        }
    }
    Text {
        visible: hoverHandler.hovered
        id: clock
        anchors.centerIn: parent
        color: "White"
        font.pointSize: 15
        Process {
            id: dateProc
            command: ["date", "+%R"]
            running: true
            stdout: StdioCollector {
                onStreamFinished: clock.text = this.text
            }
        }
        Timer {
            interval: 1000
            running: true
            repeat: true

            onTriggered: dateProc.running = true

        }
    }
    LazyLoader {
        id: dockextendedloader
        active: false

        DockExtended{ id: dockextended}
    }
    MouseArea{
        hoverEnabled: true
        anchors.fill: parent
        onClicked: {
            dockextendedloader.active = !dockextendedloader.active
        }
    }
}