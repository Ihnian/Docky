import Quickshell
import Quickshell.Io
import QtQuick

Item {
    Rectangle{
        
        color: "#BDBDBD"
        implicitWidth: 200
        implicitHeight: 100
        anchors {
            top: parent.top
            right: parent.right
            margins: 10
        }
        radius: 20 
        Text {
            id: clock
            anchors.centerIn: parent
            color: "#333333"
            font.pointSize: 25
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