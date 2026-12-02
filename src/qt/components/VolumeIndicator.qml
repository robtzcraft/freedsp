
import QtQuick

Item {
    id: root

    property real value: 0
    property real minimumValue: 0
    property real maximumValue: 100
    property color trackColor: '#444444'
    property color fillColor: '#A3BE8C'
    property int animationDuration: 120

    readonly property real level: Math.max( 0, Math.min( 1, ( value - minimumValue ) / ( maximumValue - minimumValue ) ) )

    implicitWidth: 100
    implicitHeight: 8

    Rectangle {
        id: track
        anchors.fill: parent
        radius: 2
        color: root.trackColor
        clip: true

        Rectangle {
            id: fill
            color: root.fillColor
            radius: track.radius

            width: root.vertical ? parent.width : parent.width * root.level
            height: root.vertical ? parent.height * root.level : parent.height
            x: 0
            y: root.vertical ? parent.height - height : 0

            Behavior on width  { NumberAnimation { duration: root.animationDuration; easing.type: Easing.Linear } }
            Behavior on height { NumberAnimation { duration: root.animationDuration; easing.type: Easing.Linear } }
        }
    }
}

