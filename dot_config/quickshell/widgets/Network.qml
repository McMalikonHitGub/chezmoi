import Quickshell
import QtQuick
import Quickshell.Io 
import qs.singletons
import qs.themes
TextWidget{
    id:             root
    inhalt:         "󰣺"
    function click() {
        Visible.net = !Visible.net
        Position.net = Screen.width - root.width
    }
}



