import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import Quickshell.Services.Mpris
import Quickshell.Widgets

Item {
    id: root
    implicitWidth: 300
    implicitHeight: 240
    Rectangle{
        id: rootBox
        color: "#BDBDBD"
        implicitWidth: 300
        implicitHeight: 240
        radius: 20
        anchors {
            bottom: parent.bottom
            left: parent.left
            leftMargin: 60
            bottomMargin: 10
            margins: 10
        }


        Rectangle{
            id: swap
            color: "#333333"
            implicitHeight: 30
            implicitWidth: 280
            radius: 50
            anchors {
                top: parent.top
                right: parent.right
                left: parent.left
                margins: 10
            }
        }


        ClippingRectangle {
            id: icon
            color: "transparent"
            implicitHeight: 90
            implicitWidth: 140
            radius: 20
            anchors {
                top: parent.top
                left: parent.left
                topMargin: 50
                margins: 10
            }
            Image {
                source: Mpris.players.values[0].trackArtUrl
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
                layer.enabled: true
                height: 90
                width: 140
            }
        }


        Rectangle{
            id: cavaSupport
            anchors.margins: 8
            color: "#333333"
            implicitHeight: 80
            implicitWidth: 280
            anchors{
                bottom: parent.bottom
                left: parent.left

                margins: 10
            }
            radius: 20

            Row {
                anchors.fill: parent
                anchors.margins: 14
                spacing: 3

                Repeater {
                    model: Cava.barLevels

                    Item{
                        id: barCons
                        width: (parent.width - (parent.spacing * (Cava.barCount - 1))) / Cava.barCount
                        height: parent.height

                        Rectangle {
                            anchors.bottom: parent.bottom
                            width: parent.width
                            height: Math.max(width, parent.height * modelData)
                            radius: width / 2
                            color: "white"

                            Behavior on implicitHeight{
                                NumberAnimation {
                                    duration: 50
                                    easing.type: Easing.OutQuad
                                }
                            }
                        }
                    }
                }
            }
        }


        Rectangle{
            id: buttons
            color: "#BDBDBD"
            implicitHeight: 80
            implicitWidth: 130
            radius: 20
            anchors {
                top: parent.top
                right: parent.right
                topMargin: 55
                margins: 20
            }
            property var activeMedia: Mpris.players.values[0]
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    top: parent.top
                    right: parent.right
                    topMargin: 55
                    margins: 20
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        buttons.activeMedia.next()
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "⏭"
                    font.pointSize: 15
                }
            }

            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    top: parent.top
                    right: parent.right
                    topMargin: 55
                    margins: 20
                    rightMargin: 55
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        buttons.activeMedia.togglePlaying()
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "▶"
                    font.pointSize: 15
                }
            }
            
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 30
                anchors {
                    top: parent.top
                    right: parent.right
                    topMargin: 55

                    rightMargin: 90
                }
                MouseArea{
                anchors.fill: parent
                    onClicked: {
                        buttons.activeMedia.previous()
                    }
                }
                Text{
                    anchors.centerIn: parent
                    color: "white"
                    text: "⏮"
                    font.pointSize: 15
                }
            }
            Rectangle {
                color: "black"
                implicitHeight: 30
                implicitWidth: 120
                anchors {
                    top: parent.top
                    right: parent.right
                }
                Text {
                    anchors.fill: parent
                    color: "white"
                    text: buttons.activeMedia.trackTitle
                    elide: Text.ElideRight
                    
                }
            }
            Rectangle {
                color: "black"
                implicitHeight: 15
                implicitWidth: 120
                anchors {
                    top: parent.top
                    right: parent.right

                    topMargin: 35
                }
                Text {
                    anchors.fill: parent
                    color: "white"
                    text: buttons.activeMedia.length
                    elide: Text.ElideRight
                    
                }
            }
        }
    }
}