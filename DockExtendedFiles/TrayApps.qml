import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.SystemTray
import QtQuick.Layouts
import Quickshell.DBusMenu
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
            Row {
                spacing: 4
                QsMenuOpener {
                    id: menuop
                    menu: trayit.menu
                }
                Repeater {
                    id: trayit
                    model: SystemTray.items
                    Item{
                        width: 24
                        height: 24
                        Image {
                            anchors.fill: parent
                            source: modelData.icon
                            sourceSize.width: 20
                            sourceSize.height: 20
                            fillMode: Image.PreserveAspectFit
                            smooth: true
                        }
                        MouseArea{
                            anchors.fill: parent
                            hoverEnabled: true
                            acceptedButtons: Qt.LeftButton | Qt.RightButton

                            onClicked: function(mouse) {
                                if (mouse.button === Qt.LeftButton)
                                    modelData.activate()
                                else
                                    menuop.open(modelData)
                            }
                        }
                    }
                }
        }
        }
        
    }