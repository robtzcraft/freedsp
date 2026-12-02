
import QtQuick
import QtQuick.Controls


Popup {
    id: settings
    
    property string parentRef: ''

    width: 600
    height: 400

    anchors.centerIn: Overlay.overlay
    
    modal: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent

    Component.onCompleted: { settings.open( ) }
    Component.onDestruction: { settings.close( ) }

    background: Rectangle {
        color: "blue"
        radius: 12
        border.color: "red"
    }
    Text {
        text: 'Pipewire version: ' + pw_version
    }
}
