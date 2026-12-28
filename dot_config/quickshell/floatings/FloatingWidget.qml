import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import Quickshell.Io 
import qs.themes

PanelWindow {
    id: root
    anchors {
        top: true
        right: true
    }
    color:"transparent"
    BackgroundEffect.blurRegion: Region { item: root.contentItem }
    
    Rectangle {
        anchors.fill:   parent
        border.width:   1//Themes.borderwidth
        border.color:   Themes.bordercolor
        color:          Themes.widgetcolor
        radius:         Themes.radius
    }
}
