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
    visible: Visible.clock
    margins.left: Position.clock
    function days(month){
        if (month == "Jan" || 
            month == "Mar" ||
            month == "May" ||
            month == "Jul" ||
            month == "Aug" ||
            month == "Oct" ||
            month == "Dec") {
                return 31
            } else if (month == "Feb") {
                return 28
            } else {
                return 29
            }
        }

    function month() {
        return Time.time.trim().split(" ")[1]
        console.log(Time.time.trim().split(" ")[1])
    }
    
    Grid {
        id: grid
        Repeater {
            model: days(month())
            TextWidget {
                required property real index
                inhalt: index
            }
        }
    }
}
    
