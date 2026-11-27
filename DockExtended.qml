import Quickshell
import Quickshell.Io
import QtQuick
import "DockExtendedFiles"
PanelWindow {
    exclusionMode: ExclusionMode.Ignore
    anchors {
        top: true
    }
    implicitHeight: 400
    implicitWidth: 600
    color: "transparent"

    Item {
        Rectangle {

            color: "#171717"
            implicitWidth: 600
            implicitHeight: 400
            
            bottomLeftRadius: 20
            bottomRightRadius: 20
        }
        Clock{}
    }

}