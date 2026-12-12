//@ pragma UseQApplication
import Quickshell
import Quickshell.Io
import QtQuick
import Quickshell.Services.SystemTray
import QtQuick.Layouts
import Quickshell.DBusMenu

Item {
    id: root
    property bool isVisible: false
    Rectangle{
        color: "#BDBDBD"
        implicitWidth: 300
        implicitHeight: 110
        anchors {
            top: parent.top
            left: parent.left
            leftMargin: 60
            margins: 10
        }
        radius: 20 
        Row {
            spacing: 4
            Repeater {
                id: item
                model: SystemTray.items
                Item{
                    width: 36
                    height: 36
                    Image {
                        anchors.fill: parent
                        source: modelData.icon
                        sourceSize.width: 25
                        sourceSize.height: 25
                        fillMode: Image.PreserveAspectFit
                        smooth: true
                    }
                    QsMenuAnchor {
                        id: menuop
                        anchor.window: parent
                        onClosed: {
                            root.isVisible = false
                        }
                    }
                    MouseArea{
                        anchors.fill: parent
                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton | Qt.RightButton

                        onClicked: function(mouse) {
                            if (mouse.button === Qt.LeftButton)
                                modelData.activate() 
                            else
                                menuop.menu = modelData.menu
                                menuop.anchor.item = item
                                menuop.open()
                                root.isVisible = true
                        }
                    }
                }
            }
    }
    }
    
}