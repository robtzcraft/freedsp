
import QtQuick

Item {
    id: root

    property real value: 50
    property real minimumValue: 0
    property real maximumValue: 100

    // Visual properties
    property color knobColor: "#d8dee9"
    property color trackColor: "#454b58"

    property real normalizedValue:
        (value - minimumValue) / (maximumValue - minimumValue)

    implicitWidth: 120
    implicitHeight: 120

    Rectangle {
        id: track

        anchors.fill: parent
        radius: width / 2
        color: root.trackColor

        Rectangle {
            id: indicator
            width: parent.width * root.normalizedValue
            height: parent.height
            radius: parent.radius
            color: root.knobColor
        }
        Text {
            text: value
            anchors.centerIn: parent
        }
    }

    // Interaction
    MouseArea {
        anchors.fill: parent

        onPositionChanged: function(mouse) {
            if (pressed) {
                let percentage = Math.max(
                    0,
                    Math.min(1, mouse.x / width)
                )

                root.value = root.minimumValue +
                    percentage * (root.maximumValue - root.minimumValue)
            }
        }

        onPressed: function(mouse) {
            let percentage = Math.max(
                0,
                Math.min(1, mouse.x / width)
            )

            root.value = root.minimumValue +
                percentage * (root.maximumValue - root.minimumValue)
        }
    }

    // Prevent invalid values
    onValueChanged: {
        value = Math.max(
            minimumValue,
            Math.min(maximumValue, value)
        )
    }
}
