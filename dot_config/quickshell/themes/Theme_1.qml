import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import qs.themes
import qs.widgets
import qs.singletons
import qs.floatings
PanelWindow {
    id: root
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
    color: "transparent"
    BackgroundEffect.blurRegion: Region { item: root.contentItem }

    margins{
        right: 0
        left: 0
        top: 0
        bottom: 0
    }

    anchors {
        top: true
        right: true
        left: true
        bottom: false
    }

    implicitHeight: Themes.barheight

    SuperWorkspaces{}
    Clock{}
    RightWidgets{
        id:rightwid 
        x: custom_x
        y: custom_y
    }
}
