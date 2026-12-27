import Quickshell
import Quickshell.Hyprland
import QtQuick
import Quickshell.Io
import qs.singletons
import qs.themes

TextWidget {
    id: root
    inhalt:         Themes.wlogoutwidget_icon[Themes.theme_number]
    function click() {
        Visible.wlogout     = !Visible.wlogout
        Position.wlogout    = 0// Screen.width parent.x + root.x
    }
}
