import Quickshell.Io
import QtQuick

Item {
    id: root

    property var apps: []
    property string scriptPath: Qt.resolvedUrl("../scripts/list-desktop-apps").toString().replace("file://", "")

    function normalize(value) {
        return String(value || "").toLowerCase().replace(/[^a-z0-9]+/g, " ").trim()
    }

    function score(app, query) {
        const q = normalize(query)
        if (q.length === 0)
            return 0

        const name = normalize(app.name)
        const generic = normalize(app.generic)
        const haystack = (name + " " + generic + " " + normalize(app.exec)).trim()

        if (name === q)
            return 1000
        if (name.startsWith(q))
            return 900 - name.length
        if (haystack.indexOf(q) >= 0)
            return 700 - haystack.indexOf(q)

        let pos = -1
        let total = 0
        for (let i = 0; i < q.length; i++) {
            const next = haystack.indexOf(q[i], pos + 1)
            if (next < 0)
                return 0
            total += next - pos
            pos = next
        }
        return 420 - total
    }

    function bestMatch(query) {
        let best = null
        let bestScore = 0
        for (let i = 0; i < apps.length; i++) {
            const currentScore = score(apps[i], query)
            if (currentScore > bestScore) {
                best = apps[i]
                bestScore = currentScore
            }
        }
        return bestScore >= 250 ? best : null
    }

    Process {
        id: loader
        command: [root.scriptPath]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const rows = this.text.trim().split("\n")
                const parsed = []
                for (let i = 0; i < rows.length; i++) {
                    if (rows[i].trim().length === 0)
                        continue
                    const item = JSON.parse(rows[i])
                    parsed.push(item)
                }
                root.apps = parsed
            }
        }
    }
}
