
import "."
import "../components/"

import QtQuick
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Layouts

Window {
    id: root
    title: "FreeDSP"

    readonly property int fixedWidth: 1024
    readonly property int fixedHeight: 640
    width: fixedWidth
    height: fixedHeight
    visible: true
    color: '#C6E4F0'
    minimumWidth: fixedWidth
    maximumWidth: fixedWidth
    minimumHeight: fixedHeight
    maximumHeight: fixedHeight

    ColumnLayout {
        id: masterLayout
        anchors.fill: parent
        spacing: 0
        Header {
            id: header
            width: fixedWidth
            rootRef: root
        }
        Body { }
    }
}
