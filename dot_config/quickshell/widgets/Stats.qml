import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import QtQuick
import QtQuick.Window
import QtQuick.Controls

import qs.singletons
import qs.themes

Rectangle {
    id:root
    height: Themes.barheight
    width: row.width
    color: "transparent"
    HoverHandler {
        id: mouse
    }

    property var programs: [
        {
            program:    ["kitty"],
            icon:       "",
            color:      "#27F5EB"
        },{
            program:    ["dolphin"],
            icon:       "",
            color:      "#FFFFFF"
        },{
            program:    ["firefox"],
            icon:       "󰈹",
            color:      "#F07100"
        },{
            program:    ["code"],
            icon:       "",
            color:      "#0018F0"
        },{
            program:    ["obsidian"],
            icon:       "",
            color:      "#C000F0"
        },{
            program:    ["inkscape"],
            icon:       "",
            color:      "white"
        },{
            program:    ["discord"],
            icon:       "",
            color:      "#5959F7"
        },{
            program:    ["steam"],
            icon:       "",
            color:      "#C7C7D1"
        },{
            program:    ["spotify-launcher"],
            icon:       "",
            color:      "#18B828"
        }
    ]
    Row {
        id: row
        property bool extended

        spacing: Themes.gap

        TextWidget {
            visible: true
            inhalt: ""
        }

        Repeater {
            model:                  root.programs
            TextWidget {
                id:w
                required property var modelData
                required property real index
                property bool vis
                inhalt:             modelData.icon
                visible:            mouse.hovered ? vis : false
                textcolor:          modelData.color
                fontsize:           18
                property string visible_changer: modelData.program

                Process {
                    id: run_app
                    command: modelData.program
                }

                function click() {
                    run_app.running = true
                }

                Connections {
                    target: mouse
                    function onHoveredChanged() {

                        if (mouse.hovered) {
                            visTimer.restart()
                        } else {
                            visTimer.stop()
                            vis =   false
                        }
                    }
                }

                Timer {
                    id:             visTimer
                    interval:       index*70
                    repeat:         false
                    running:        mouse.hovered
                    onTriggered: {
                        vis =       true
                    }
                }

                Behavior on width {
                    NumberAnimation {duration:100}
                }
            }
        }
    }
}
