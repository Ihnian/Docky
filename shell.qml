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
                    console.log("ping")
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