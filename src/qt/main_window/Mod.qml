
import "."
import "../components/"

import QtQuick
import QtQuick.Window
import QtQuick.Layouts

Window {
    id: root
    title: "FreeDSP"

    readonly property int fixedWidth: 1020
    readonly property int fixedHeight: 720
    width: fixedWidth
    height: fixedHeight
    visible: true
    color: '#2E3440'
    minimumWidth: fixedWidth
    maximumWidth: fixedWidth
    minimumHeight: fixedHeight
    maximumHeight: fixedHeight

    ColumnLayout {
        id: masterLayout
        anchors.fill: parent
        Header {
            id: header
            width: fixedWidth
            rootRef: root
        }
        Rectangle {
            id: body
            color: 'red'
            Layout.fillHeight: true
            Layout.fillWidth: true
            Text {
                text: 'Content'
                anchors.centerIn: parent
            }
        }
    }
}
