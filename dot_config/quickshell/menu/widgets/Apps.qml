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
import qs.menu.widgets

GridLayout {
    id: root
    visible: false
    required property var programs

    Repeater {
        id: repeater_apps
        model: Object.keys(root.programs.content)
        TextWidget {
            id: app_icon_widget
            required property var modelData
            required property real index
            property bool vis
            inhalt: root.programs.content[modelData].icon
            visible: apps.visible ? vis : false
            fontsize: 80
            implicitWidth: fontsize + 5
            implicitHeight: implicitWidth
            Process {
                id: run 
            }
            function click() {
                run.command = root.programs.content[modelData].command
                run.running = true
            }
            Timer {
                id: visTimer 
                interval: index * 50
                repeat: false
                running: visTimerRunning
                onTriggered: {
                    vis = true
                }
            }
        }
    }
}

