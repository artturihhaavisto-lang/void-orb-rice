import QtQuick

Item {
    id: root

    property int screenW: width
    property int screenH: height
    property int starCount: Math.max(34, Math.min(96, Math.floor((screenW * screenH) / 26000)))
    property var smallGlyphs: ["·", "."]
    property var mediumGlyphs: [".", "+"]
    property var largeGlyphs: ["*", "+"]

    function randomBetween(min, max) {
        return min + Math.random() * (max - min)
    }

    Repeater {
        model: root.starCount

        Text {
            id: star

            property real baseOpacity: root.randomBetween(0.12, 0.48)
            property real highOpacity: Math.min(0.74, baseOpacity + root.randomBetween(0.08, 0.24))
            property real lowOpacity: Math.max(0.05, baseOpacity - root.randomBetween(0.04, 0.11))
            property int smallSize: Math.round(root.randomBetween(7, 10))
            property int mediumSize: smallSize + Math.round(root.randomBetween(2, 4))
            property int largeSize: mediumSize + Math.round(root.randomBetween(2, 4))

            x: root.randomBetween(18, Math.max(20, root.width - 24))
            y: root.randomBetween(18, Math.max(20, root.height - 24))
            text: root.smallGlyphs[Math.floor(Math.random() * root.smallGlyphs.length)]
            color: "#8a8a8a"
            opacity: lowOpacity
            font.family: "JetBrains Mono"
            font.pixelSize: smallSize
            renderType: Text.NativeRendering

            Behavior on opacity {
                NumberAnimation {
                    duration: root.randomBetween(700, 1600)
                    easing.type: Easing.InOutSine
                }
            }

            Behavior on font.pixelSize {
                NumberAnimation {
                    duration: root.randomBetween(260, 620)
                    easing.type: Easing.InOutSine
                }
            }

            Timer {
                interval: root.randomBetween(1800, 6200)
                running: true
                repeat: true
                triggeredOnStart: true

                onTriggered: {
                    interval = root.randomBetween(2200, 7200)
                    const phase = Math.random()

                    if (phase < 0.42) {
                        star.text = root.smallGlyphs[Math.floor(Math.random() * root.smallGlyphs.length)]
                        star.font.pixelSize = star.smallSize
                        star.opacity = star.lowOpacity
                        star.color = "#6f6f6f"
                    } else if (phase < 0.78) {
                        star.text = root.mediumGlyphs[Math.floor(Math.random() * root.mediumGlyphs.length)]
                        star.font.pixelSize = star.mediumSize
                        star.opacity = star.baseOpacity
                        star.color = "#9a9a9a"
                    } else {
                        star.text = root.largeGlyphs[Math.floor(Math.random() * root.largeGlyphs.length)]
                        star.font.pixelSize = star.largeSize
                        star.opacity = star.highOpacity
                        star.color = "#f2f2f2"
                    }
                }
            }
        }
    }
}
