import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Shapes 1.11
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import qs.widgets
import qs.themes
Rectangle {
    visible: true
    id: root
    required property var wallpaper_list
    anchors.fill: parent

    color: "transparent"
    MouseArea {
        id: scroll_mouse
        anchors.fill: parent
        onWheel: (wheel) => {
            if (wheel.angleDelta.x < 0) {
                if (row.x > Screen.width - row.width ) {
                    row.x = row.x - 10
                }
            } else if (wheel.angleDelta.x > 0) {
                if (row.x < 0) {
                    row.x = row.x + 10
                }
            }
        }
    }


    RowLayout {
        id: row
        y: (parent.height-height ) / 2 

        Repeater {
            id: repeater
            model: wallpaper_list
            Item {
                required property string modelData
                required property real index
                property bool vis
                property real hard_height: root.height/2
                property real custom_height: hard_height
                property real distanceFromCenter: ( (index * hard_height) - row.x )
                Component.onCompleted: {
                    console.log(index * hard_height)
                    console.log(distanceFromCenter)
                }

                id: container
                width: custom_height
                height: custom_height
                visible: true
                Image {
                    //anchors.fill: parent
                    width: mouse.containsMouse ? custom_height : custom_height - 10 
                    height:mouse.containsMouse ? custom_height : custom_height - 10 
                    anchors.centerIn: parent
                    Behavior on width {
                        NumberAnimation {
                            duration: 100
                        }
                    }
                    Behavior on height {
                        NumberAnimation {
                            duration: 100
                        }
                    }
                    Behavior on opacity {
                        NumberAnimation {
                            duration: 100
                        }
                    }

                    id: image
                    source: "file:///home/malik/Images/wp/" + modelData
                    fillMode: Image.PreserveAspectCrop
                    opacity: mouse.containsMouse ? 0.9 : 0.7
                }
                MouseArea {
                    id: mouse 
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        changewp.running = true
                        console.log()
                    hoverEnabled: true
                }
                Process {
                    id: changewp
                    command: ["hyprctl","hyprpaper","wallpaper","," + "/home/malik/Images/wp/" + modelData]
                }
            }
        }
    }
}
}

