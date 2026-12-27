import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import Quickshell.Io
import qs.widgets
import qs.themes
import qs.singletons


FloatingWidget {
    id: root
    visible: Visible.wlogout
    margins.right: 0//Position.wlogout 
    //width: parent.width - margins.left 
    property list<var> placeholder: [
        {
            text: "shutdown",
            command: ["shutdown","now"]
        },{
            text: "reboot",
            command: ["reboot"]
        },{
            text: "lock",
            command: ["hyprlock"]
        }
    ]

    Column {
        Repeater {
            model: placeholder
            TextWidget {
                required property var modelData
                inhalt: modelData.text
                function click() {
                    proc.running = true
                    Visible.wlogout = false
                }
                height: root.height/placeholder.length
                width: root.width
                Process {
                    id: proc
                    command: modelData.command
                    running: false
                }
            }
        }
    }
}
