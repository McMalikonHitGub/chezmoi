import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import Quickshell.Io 
import qs.themes
import qs.singletons


FloatingWidget {
    id: root
    visible: Visible.net
    margins.right: Visible.wlogout ? (Visible.sound ? 2 * root.width : root.width) : Visible.sound ? root.width : 0 
    Text {
        text: "NET"
    }
}
