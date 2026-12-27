import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io 
import qs.themes
import qs.singletons
import qs.widgets


FloatingWidget {
    id: root
    visible: Visible.sound
    margins.right: Visible.wlogout ? root.width : 0
    function generateRandomList(count, min, max) {
        return Array.from({length: count}, () =>
            Math.floor(Math.random() * (max - min + 1)) + min
        )
    }
    Timer {
        repeat: true
        interval: 1000
        running: root.visible
        onTriggered: numbers = generateRandomList(30, 10, 70)
    }
    ColumnLayout {
        spacing: 0
        Item {
            width: root.width
            height: root.height/3
            
            RowLayout {
                anchors.centerIn: parent
                TextWidget {
                    inhalt: ""
                }
                TextWidget {
                    inhalt: "output"
                }
            }
        }
        Item {
            width: root.width
            height: root.height/3
            RowLayout {
                anchors.centerIn: parent
                TextWidget {
                    inhalt: ""
                }
                TextWidget {
                    inhalt: "input"
                }
            }
        }
        Item {
            width: root.width
            height: root.height/3
            Rectangle {
                anchors.fill: parent
                color: "green"
            }
        }        
    }


    property var numbers: generateRandomList(30, 10, 70)
    Row {
        spacing: 1
        anchors.fill: parent
        Repeater {
            model: numbers
            Rectangle {
                required property var modelData
                required property int index
                width: root.width/numbers.length
                height: modelData
                anchors.bottom: parent.bottom

                opacity: 0.1

                Behavior on implicitHeight {
                    NumberAnimation {
                        duration: 500
                        easing.type: Easing.InOutSine
                    }
                }
            }
        }
    }
}
