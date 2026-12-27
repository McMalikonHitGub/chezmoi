import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts
import Quickshell.Io
import qs.widgets
import qs.themes
import qs.singletons

FloatingWidget {
    id: root
    margins.right: margin() 
    function margin() {
        return number_of_floatings() * root.width
    }

    function number(visible_boolian) {
        if (visible_boolian) {
            return 1
        } else {
            return 0
        }
    }

    function number_of_floatings() {
        return number(Visible.wlogout) + number(Visible.sound) + number(Visible.net)
    }

    property var numbers: []

    property list<string> colors: ["blue","orange","red"]
    property list<var> profiles: [
                {
                    icon: "savin",
                    command: ["powerprofilesctl","set","power-saver"]
                },{
                    icon: "balanced",
                    command: ["powerprofilesctl","set","balanced"]
                },{
                    icon: "perform",
                    command: ["powerprofilesctl","set","performance"]
                }
            ]
    function wave(amp,off,i) {
        return amp * Math.sin(off + i * 0.1) + amp/3 * Math.sin(off + i * 0.1/3)
    }

    visible: Visible.power
    property real selectedButton: 2
    TextWidget {
        id: testlol
        visible: true
        inhalt: profiles[selectedButton].icon
        x: (parent.width - width)/2
        Behavior on implicitWidth {
            NumberAnimation {
                duration: 100 
            }
        }

        function click() {
            circle_mode()
            changePowerProfile.command = profiles[selectedButton].command
            changePowerProfile.running = true
            getPowerProfile.running = true
        }
        function circle_mode() {
            if (root.selectedButton == 2) {
                root.selectedButton = 0 
            } else {
                root.selectedButton = root.selectedButton + 1
            }
        }

        

        Process {
            id: changePowerProfile
        }
        Process {
            id: getPowerProfile
            command: ["powerprofilesctl","get"]
            stdout: StdioCollector {
                onStreamFinished: {
                    //testlol.inhalt = this.text.trim()
                }
            }
        }
    }

    Text { 
        visible: true
        text: Power.batteryPercent + "%"
        anchors.centerIn: parent
        color: "white"
        font {
            family: "Monocraft"
            pixelSize: 15
        }
    }
                
    property real offset: 0
    property real speed_wave:  100/(selectedButton + 1)
    property real amplitude: (selectedButton + 1) * 2
    RowLayout {
        spacing: 0
        Repeater {
            model: 100
            Rectangle {
                visible: true
                required property real index
                anchors.bottom: parent.bottom
                //Layout.alignment: Qt.AlignBottom
                width: root.width/100
                height: Power.batteryPercent + wave(amplitude,offset,index)
                Behavior on height {
                    NumberAnimation {
                        duration: 100
                    }
                }
                opacity: (index*0.01) ** 2
            }
        }
    }
    Timer {
        id: speed
        repeat: true
        running: root.visible
        interval: speed_wave
        onTriggered: {
            offset = offset + 0.1
        }
    }
}
