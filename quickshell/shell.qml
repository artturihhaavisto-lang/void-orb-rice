import Quickshell
import Quickshell.Wayland
import QtQuick
import "components"

ShellRoot {
    id: root

    Variants {
        model: Quickshell.screens

        PanelWindow {
            id: shell
            required property var modelData

            screen: modelData
            anchors.top: true
            anchors.left: true
            anchors.right: true
            anchors.bottom: true
            exclusionMode: ExclusionMode.Ignore
            aboveWindows: false
            color: "#000000"
            implicitWidth: modelData.width
            implicitHeight: modelData.height
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.OnDemand

            Rectangle {
                anchors.fill: parent
                color: "#000000"

                Starfield {
                    anchors.fill: parent
                    screenW: shell.modelData.width
                    screenH: shell.modelData.height
                }

                SketchPrompt {
                    id: prompt
                    width: Math.max(540, Math.min(parent.width * 0.62, 980))
                    height: Math.max(48, Math.min(parent.height * 0.07, 66))
                    x: parent.width / 2 - width / 2
                    y: parent.height / 2 - height / 2
                    focus: true
                }
            }
        }
    }
}
