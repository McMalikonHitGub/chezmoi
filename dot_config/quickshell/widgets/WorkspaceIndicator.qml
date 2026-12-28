import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import qs.themes

ShellRoot {
    Variants {
        model: Quickshell.screens

PanelWindow {
    id: floatingWindow
    BackgroundEffect.blurRegion: Region { item: floatingWindow.contentItem } 
    required property var modelData
    screen: modelData

    anchors {
        right:      true
        bottom:     true
    }

    margins {
        right:      Themes.barheight
        bottom:     Themes.barheight
    }

    implicitWidth:  Screen.height/20
    implicitHeight: implicitWidth


    color: "transparent"

    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None

    mask: Region{}
    Rectangle {
        id: rect
        anchors.fill: parent
        color: Themes.widgetcolor
        border.width: 1 //Themes.borderwidth 
        border.color: Themes.bordercolor
        radius: Themes.radius
        Text {
            anchors.centerIn: parent
            color: Themes.textcolor
            text: {
                let monitor = Hyprland.monitorFor(modelData)
                return monitor.activeWorkspace ? monitor.activeWorkspace.id : ""
            }
            font.pixelSize: floatingWindow.implicitWidth/2
            font.family: Themes.font[Themes.theme_number]
        }
    }
}
}
}
