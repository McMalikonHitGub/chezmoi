import Quickshell
import Quickshell.Io 
import QtQuick

import qs.themes

TextWidget {
    id: root
    inhalt: returnIconFromBrightness(brightness)
    color: "transparent"
    property real brightness: 0
    Process {
        id: get_brightness
        command: ["brightnessctl","info"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const raw = this.text.trim()
                const row = raw.split("\n")
                const brightness = row[1].split(" ")
                const res = brightness[3].split("(")[1].split(")")[0].split("%")[0]
                root.brightness = res
            }
        }
    }

    property list<string> brightnessIcons: ["󰹐","󱩎","󱩏","󱩐","󱩑","󱩒","󱩓","󱩔","󱩕","󱩖","󰛨"]
    function returnIconFromBrightness(brightness) {
        if (brightness >= 95) {
            return brightnessIcons[10]
        } else if (brightness >= 85) {
            return brightnessIcons[9]
        } else if (brightness >= 75) {
            return brightnessIcons[8]
        } else if (brightness >= 65) {
            return brightnessIcons[7]
        } else if (brightness >= 55) {
            return brightnessIcons[6]
        } else if (brightness >= 45) {
            return brightnessIcons[5]
        } else if (brightness >= 35) {
            return brightnessIcons[4]
        } else if (brightness >= 25) {
            return brightnessIcons[3]
        } else if (brightness >= 15) {
            return brightnessIcons[2]
        } else if (brightness >= 5) {
            return brightnessIcons[1]
        } else {
            return brightnessIcons[0]
        }
    }

    IpcHandler {
        target: "brightness"
        function update(): void {
            get_brightness.running = true
        }
    }
}
