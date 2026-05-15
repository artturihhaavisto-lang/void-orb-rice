import QtQuick

Item {
    id: root

    property color lineColor: "#f2f2f2"
    property real breath: 1.0

    transform: Scale {
        origin.x: root.width / 2
        origin.y: root.height / 2
        xScale: root.breath
        yScale: root.breath
    }

    SequentialAnimation on breath {
        loops: Animation.Infinite
        NumberAnimation { to: 1.018; duration: 4200; easing.type: Easing.InOutSine }
        NumberAnimation { to: 0.994; duration: 4800; easing.type: Easing.InOutSine }
    }

    Canvas {
        id: canvas
        anchors.fill: parent

        onPaint: {
            const ctx = getContext("2d")
            ctx.reset()
            ctx.clearRect(0, 0, width, height)
            ctx.strokeStyle = root.lineColor
            ctx.lineWidth = Math.max(1.1, width * 0.007)
            ctx.lineCap = "round"
            ctx.lineJoin = "round"

            function ring(seed, ox, oy, sx, sy) {
                const cx = width * 0.5 + ox
                const cy = height * 0.52 + oy
                const rx = width * sx
                const ry = height * sy
                ctx.beginPath()
                for (let i = 0; i <= 96; i++) {
                    const a = (Math.PI * 2 * i) / 96
                    const wobble = 1
                        + 0.055 * Math.sin(a * 3.0 + seed)
                        + 0.028 * Math.cos(a * 7.0 + seed * 1.7)
                        + 0.018 * Math.sin(a * 11.0 + seed * 0.4)
                    const x = cx + Math.cos(a) * rx * wobble
                    const y = cy + Math.sin(a) * ry * (wobble + 0.02 * Math.sin(a * 2.0 + seed))
                    if (i === 0)
                        ctx.moveTo(x, y)
                    else
                        ctx.lineTo(x, y)
                }
                ctx.stroke()
            }

            ring(0.6, -1, 1, 0.405, 0.37)
            ctx.globalAlpha = 0.72
            ring(2.1, 2, -1, 0.392, 0.382)
            ctx.globalAlpha = 0.42
            ring(4.3, -3, 2, 0.417, 0.358)
            ctx.globalAlpha = 1.0
        }
    }

    Timer {
        interval: 150
        running: true
        repeat: true
        onTriggered: canvas.requestPaint()
    }
}
