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

            color: "#FFFFFF"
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
        color: '#333333'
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
}