import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.SystemTray


    Item {
        Rectangle{
            
            color: "black"
            implicitWidth: 300
            implicitHeight: 100
            anchors {
                top: parent.top
                left: parent.left
                leftMargin: 60
                margins: 10
            }
            radius: 20 
        }
        ShellRoot {
            Variants {
                model: SystemTray.items
                
            }
        }
    }