import Quickshell.Io
import QtQuick
import "../services"

FocusScope {
    id: root

    property string query: "hi"
    property color lineColor: "#e8e8e8"
    property color textColor: "#ffffff"
    property int paddingX: Math.max(22, height * 0.42)

    Launcher {
        id: launcher
        query: root.query
    }

    Canvas {
        id: outline
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            const m = Math.max(3, height * 0.08)
            const r = height * 0.46
            const w = width - m * 2
            const h = height - m * 2

            ctx.reset()
            ctx.clearRect(0, 0, width, height)
            ctx.fillStyle = "#000000"
            ctx.strokeStyle = root.lineColor
            ctx.lineWidth = Math.max(1.2, height * 0.035)
            ctx.lineCap = "round"
            ctx.lineJoin = "round"

            function sketch(offset, alpha, wobble) {
                ctx.globalAlpha = alpha
                ctx.beginPath()
                ctx.moveTo(m + r + offset, m + wobble)
                ctx.lineTo(m + w - r + offset * 0.4, m - wobble)
                ctx.quadraticCurveTo(m + w + offset, m + h * 0.08, m + w - wobble, m + r)
                ctx.lineTo(m + w + wobble, m + h - r)
                ctx.quadraticCurveTo(m + w - offset, m + h, m + w - r, m + h - offset)
                ctx.lineTo(m + r - offset, m + h + wobble)
                ctx.quadraticCurveTo(m + offset, m + h - h * 0.08, m + wobble, m + h - r)
                ctx.lineTo(m - wobble, m + r)
                ctx.quadraticCurveTo(m - offset, m + offset, m + r + offset, m + wobble)
                ctx.closePath()
                if (alpha > 0.9)
                    ctx.fill()
                ctx.stroke()
            }

            sketch(0, 1.0, 0.6)
            sketch(1.8, 0.55, -0.8)
            sketch(-1.4, 0.32, 1.2)
            ctx.globalAlpha = 1.0
        }
    }

    TextInput {
        id: input
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: root.paddingX
        anchors.rightMargin: root.paddingX
        text: root.query
        color: root.textColor
        selectedTextColor: "#000000"
        selectionColor: "#ffffff"
        font.family: "JetBrains Mono"
        font.pixelSize: Math.max(20, Math.min(32, root.height * 0.46))
        renderType: Text.NativeRendering
        focus: true
        clip: true
        cursorVisible: activeFocus

        onTextChanged: root.query = text

        Keys.onReturnPressed: launcher.activate()
        Keys.onEnterPressed: launcher.activate()
        Keys.onEscapePressed: {
            text = "hi"
            root.query = "hi"
            forceActiveFocus()
        }
    }

    Text {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.bottom
        anchors.topMargin: Math.max(10, root.height * 0.22)
        anchors.leftMargin: root.paddingX + 2
        anchors.rightMargin: root.paddingX
        text: launcher.suggestionText
        visible: launcher.hasAppMatch
        color: "#8a8a8a"
        opacity: visible ? 1 : 0
        font.family: "JetBrains Mono"
        font.pixelSize: Math.max(12, Math.min(16, root.height * 0.24))
        renderType: Text.NativeRendering
        elide: Text.ElideRight

        Behavior on opacity {
            NumberAnimation {
                duration: 140
                easing.type: Easing.InOutSine
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        acceptedButtons: Qt.LeftButton
        onClicked: input.forceActiveFocus()
    }
}
