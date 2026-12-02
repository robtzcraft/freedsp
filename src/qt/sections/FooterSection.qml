
import QtQuick
import QtQuick.Layouts

import '../components'

Item {
    id: root
    visible: true
    implicitWidth: 0
    implicitHeight: 80

    Rectangle {
        anchors.fill: parent
        color: "#282828"
    }

    RowLayout {
        anchors.fill: root
        anchors.leftMargin: 40
        anchors.rightMargin: 40
        spacing: 0
        ColumnLayout {
            Text {
                text: 'Input'
                color: 'white'
            }
            VolumeIndicator { value: 90 }
        }
        ColumnLayout { Layout.fillWidth: true }
        ColumnLayout {
            Text {
                text: 'Output'
                color: 'white'
            }
            VolumeIndicator { value: 30 }
        }
    }
}
