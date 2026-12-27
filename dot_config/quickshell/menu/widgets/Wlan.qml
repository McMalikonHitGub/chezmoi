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

ColumnLayout {
    id: root
    TextWidget {
        inhalt: "Heading"
    }
    RowLayout {
        id: wlanrow
        ColumnLayout {
            id: wlan_list
            TextWidget {
                id: wlan_heading
                inhalt: "available networks"
            }
            Repeater {
                model: 10
                RowLayout {
                    required property real index
                    property real wlan_number: index    
                    TextWidget {
                        inhalt: "Wlan " + wlan_number
                    }
                    TextWidget {
                        inhalt: "psk"
                    }
                    TextWidget {
                        inhalt: "signal strength"
                    }
                }
            }
        }
        ColumnLayout {
            id: options_wlan
            TextWidget {
                inhalt: "perform action on Network"
            }
            Repeater {
                model: 5 
                TextWidget {
                    required property real index
                    inhalt: "Option " + index
                }
            }
        }
        ColumnLayout {
            id: stats
            TextWidget {
                inhalt: "Network Stats"
            }
            Repeater {
                model: 10
                TextWidget {
                    required property real index
                    inhalt: "stat " + index 
                }
            }
        }
    }
}

