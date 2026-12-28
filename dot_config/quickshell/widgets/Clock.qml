import Quickshell
import QtQuick
import qs.singletons
import qs.themes

TextWidget {
    id: root
    anchors.centerIn: parent
    inhalt:         Time.time
    function click() {
        Visible.clock   = !Visible.clock
        Position.clock = root.x + parent.x
    }
}
