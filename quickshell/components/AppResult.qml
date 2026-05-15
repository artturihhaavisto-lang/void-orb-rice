import QtQuick

Item {
    id: root

    property string name: ""
    property bool active: false

    width: parent ? parent.width : 0
    height: 24
    visible: name.length > 0

    Text {
        anchors.fill: parent
        text: root.name
        color: root.active ? "#ffffff" : "#8a8a8a"
        font.family: "JetBrains Mono"
        font.pixelSize: 14
        elide: Text.ElideRight
        renderType: Text.NativeRendering
    }
}
