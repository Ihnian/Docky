import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.SystemTray
import QtQuick.Layouts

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
                QsMenuAnchor{
                    id: menuarchons
                }
                spacing: 8
                Repeater {
                    model: SystemTray.items

                    delegate: Item {
                        required property var modelData
                        width: 24
                        height: 24

                        Image {
                            anchors.fill: parent
                            source: modelData.icon
                            sourceSize.width: 24
                            sourceSize.height: 24
                            fillMode: Image.PreserveAspectFit
                        }
                        MouseArea{
                            acceptedButtons: Qt.RightButton
                            
                            onClicked: mouse => {
                                if (mouse.button === Qt.RightButton)
                                    modelData.activate()
                                else if (mouse.button === Qt.LeftButton)
                                    menuarchons.menu = trayItem.modelData.menu
                                    menuarchons.anchor.item = trayItem
                                    menuarchons.open()
                            }
                        }
                    }
                }
            }
        }
        
    }