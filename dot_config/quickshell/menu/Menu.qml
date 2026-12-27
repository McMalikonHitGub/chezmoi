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

PanelWindow {
	id: root
	anchors {
		top: 	true
		right: 	true
		bottom: true
		left:	true
    }

    property bool visTimerRunning: false

	WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand
	visible: false
    color: "transparent"
    implicitWidth: Screen.width
    implicitHeight: Screen.height
	focusable: true
    BackgroundEffect.blurRegion: Region { item: root.contentItem }

    IpcHandler {
        target: "root"
        function toggle(): void {
            root.visible = !root.visible
            if (root.visible) {
                wallpaper_selector.visible = false
            }
        }
    }
    property var menuData: ({})
    property var menuHeaders: []
    onVisibleChanged: {
        if (root.visible) {
            initialread.running = true
            getwps.running = true
        }
    }

    Process {
        id: initialread
        command: ["cat","/home/malik/.config/quickshell/menu/buttons.json"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                root.menuData = JSON.parse(text)
                root.menuHeaders = Object.keys(root.menuData)

                console.log("JSON loaded")
                console.log(root.menuHeaders)
                } catch (e) {
                console.log("Error loading JSON", e)
                }
            }
        }
    }

    property var wps: []
    Process {
        id: getwps
        command: ["ls","/home/malik/Images/wp/"]
        stdout: StdioCollector {
            onStreamFinished: {
                const raw = this.text.trim()
                const w = raw.split("\n")
                root.wps = w
            }
        }
    }

    ColumnLayout {
        id: col
        spacing: 0
        Item {
            id: buttonContainer
            width: root.width
            height: root.height/10
            Rectangle {
                anchors.fill: parent
                border.width: 1
                border.color: "white"
                color: "transparent"
            }
            RowLayout {
                id: row
                property real selected
                spacing: 0
                Repeater {
                    model: root.menuHeaders 
                    TextWidget {
                        visible: true
                        required property var modelData
                        required property real index
                        inhalt: root.menuData[modelData].icon
                        implicitWidth: buttonContainer.width/root.menuHeaders.length
                        implicitHeight: buttonContainer.height
                        function click() {
                            row.selected = index
                            if (modelData == "Ethernet") {
                                wlan.visible = !wlan.visible
                            } else if (modelData == "Wallpaper") {
                                wallpaper_selector.visible = !wallpaper_selector.visible
                            }
                        }
                    }
                }
            }
        }
        Item {
            id: container
            width: root.width
            height: root.height* 9/10
            Rectangle {
                anchors.fill: parent
                border.width: 1
                border.color: "white"
                color: "transparent"
            }
            Wallpaper {
                id: wallpaper_selector
                visible: false
                wallpaper_list: root.wps
            }
            Wlan {
                id: wlan 
                visible: false
            }
        }
    }
}
