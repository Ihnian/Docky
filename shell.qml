//@ pragma UseQApplication
import Quickshell
import Quickshell.Io
import QtQuick

ShellRoot{
    
    Scope{
        Dock{
            MouseArea{
                anchors.fill: parent
                hoverEnabled: true
                onClicked: {
                    dockextendedloader.active = !dockextendedloader.active
                }
            }
        }
    }
    LazyLoader {
        id: dockextendedloader
        active: false
        
        DockExtended{ onClose: {dockextendedloader.active = false}}
    }
}