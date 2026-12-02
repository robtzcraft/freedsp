
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Item {

    id: root
    implicitHeight: 60

    required property ApplicationWindow rootRef
    
    RowLayout {
        id: body
        anchors.fill: parent
    
        Text {
            Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
            text: 'FreeDSP'
            font.pointSize: 10
            font.weight: 700
            lineHeight: 0
            color: 'black'
        }
        MouseArea {
            Layout.fillHeight: true
            Layout.fillWidth: true
            onPressed: {
                rootRef.startSystemMove( )
            }
        }
        Button {
            text: 'Open settings'
            onClicked: settings_loader.active = true
        }
    }
}

