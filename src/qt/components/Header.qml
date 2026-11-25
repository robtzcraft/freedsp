
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root
    implicitWidth: 0
    implicitHeight: 36
    visible: true
    color: 'transparent'

    required property Window rootRef

    RowLayout {
        anchors.fill: root
        Text {
            text: 'FreeDSP'
            font.pointSize: 14
            color: 'white'
            Layout.alignment: Qt.AlignVCenter       // Bug: text must be on the center of header
        }
        MouseArea {
            Layout.fillHeight: true
            Layout.fillWidth: true
            onPressed: {
                rootRef.startSystemMove( )
            }
        }
    }
}
