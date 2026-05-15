import Quickshell.Io
import QtQuick

Item {
    id: root

    property string query: ""
    property string scriptPath: Qt.resolvedUrl("../scripts/void-launch").toString().replace("file://", "")
    property var currentMatch: appIndex.bestMatch(query)
    property bool hasAppMatch: currentMatch !== null
    property string suggestionText: hasAppMatch ? ("launching " + currentMatch.name) : ""

    property AppIndex appIndex: AppIndex {}

    function activate() {
        const text = query.trim()
        if (text.length === 0)
            return

        const app = currentMatch
        if (app !== null)
            runner.command = [scriptPath, "--desktop", app.desktop]
        else
            runner.command = [scriptPath, "--query", text]

        runner.running = true
    }

    Process {
        id: runner
        running: false
    }
}
