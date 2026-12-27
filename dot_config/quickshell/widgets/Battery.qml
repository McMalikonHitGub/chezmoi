import Quickshell
import QtQuick
import qs.singletons
import qs.themes

TextWidget {
    id:             root
    inhalt:         returnIconFromBattery(Power.batteryPercent)
    color:          "transparent"
    function click() {
        console.log(Power.batteryPercent)
        Position.power = root.x + root.parent.x
        Visible.power = !Visible.power
    }
    property list<string> batteryIcons: ["󰁺","󰁻","󰁼","󰁽","󰁾","󰁿","󰂀","󰂁","󰂂","󰁹"]

    function returnIconFromBattery(percent) {
        if (percent >= 95) {
            return batteryIcons[9]
        } else if (percent >= 85) {
            return batteryIcons[8]
        } else if (percent >= 75) {
            return batteryIcons[7]
        } else if (percent >= 65) {
            return batteryIcons[6]
        } else if (percent >= 55) {
            return batteryIcons[5]
        } else if (percent >= 45) {
            return batteryIcons[4]
        } else if (percent >= 35) {
            return batteryIcons[3]
        } else if (percent >= 25) {
            return batteryIcons[2]
        } else if (percent >= 15) {
            return batteryIcons[1]
        } else if (percent >= 5) {
            return batteryIcons[0]
        }
    }
}
 
