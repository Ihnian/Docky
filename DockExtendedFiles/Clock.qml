import Quickshell
import Quickshell.Io
import QtQuick


    Item {
        Rectangle{
            
            color: "black"
            implicitWidth: 200
            implicitHeight: 100
            anchors {
                top: parent.top
                right: parent.right
                margins: 10
            }
            radius: 20 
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
        }
    }