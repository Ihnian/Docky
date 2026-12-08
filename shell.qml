//@ pragma UseQApplication
import Quickshell
import Quickshell.Io
import QtQuick

ShellRoot{
    Scope{
        Variants{
            model: Quickshell.screens;
            delegate: Component{
                Dock{
                    required property var modelData
                    screen: modelData
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            dockextendedloader.active = !dockextendedloader.active
                        }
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
}