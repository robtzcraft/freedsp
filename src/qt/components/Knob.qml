
import QtQuick

Item {
    id: root

    // Value configuration
    property real value: 50
    property real minimumValue: 0
    property real maximumValue: 100

    // Dial configuration
    property int tickCount: 13
    property real startAngle: 135
    property real sweepAngle: 270

    // Colors
    property color tickColor: "#55575a"
    property color knobColor: "#242424"
    property color borderColor: "#414141"
    property color indicatorColor: "#777777"

    // Dimensions
    implicitWidth: 240
    implicitHeight: 240

    readonly property real centerX: width / 2
    readonly property real centerY: height / 2

    readonly property real knobRadius: width * 0.32
    readonly property real tickRadius: width * 0.44
    readonly property real indicatorRadius: knobRadius * 0.66

    readonly property real normalizedValue:
        (value - minimumValue) / (maximumValue - minimumValue)

    readonly property real currentAngle:
        startAngle + normalizedValue * sweepAngle

    // Scale marks
    Repeater {
        model: root.tickCount

        delegate: Item {
            anchors.fill: parent

            rotation: root.startAngle +
                index * root.sweepAngle / (root.tickCount - 1)

            Rectangle {
                width: 4
                height: 11

                radius: 2

                x: root.centerX - width / 2
                y: root.centerY - root.tickRadius - height / 2

                color: root.tickColor
            }
        }
    }

    // Main knob
    Rectangle {
        id: knob

        width: root.knobRadius * 2
        height: width

        anchors.centerIn: parent

        radius: width / 2

        color: root.knobColor

        border.width: 2
        border.color: root.borderColor

        // Inner surface
        Rectangle {
            anchors.fill: parent
            anchors.margins: 5

            radius: width / 2

            color: "transparent"
            border.width: 1
            border.color: "#292929"
        }
    }

    // Position indicator
    Rectangle {
        id: indicator

        width: 13
        height: 13

        radius: width / 2

        color: root.indicatorColor

        x: root.centerX +
            Math.cos(root.currentAngle * Math.PI / 180) *
            root.indicatorRadius - width / 2

        y: root.centerY +
            Math.sin(root.currentAngle * Math.PI / 180) *
            root.indicatorRadius - height / 2
    }

    // Mouse interaction
    MouseArea {
        anchors.fill: parent

        onPressed: function(mouse) {
            updateKnob(mouse.x, mouse.y)
        }

        onPositionChanged: function(mouse) {
            if (pressed)
                updateKnob(mouse.x, mouse.y)
        }

        function updateKnob(x, y) {
            let dx = x - root.centerX
            let dy = y - root.centerY

            let angle = Math.atan2(dy, dx) * 180 / Math.PI

            let relativeAngle =
                (angle - root.startAngle + 360) % 360

            relativeAngle = Math.max(
                0,
                Math.min(root.sweepAngle, relativeAngle)
            )

            root.value = root.minimumValue +
                (relativeAngle / root.sweepAngle) *
                (root.maximumValue - root.minimumValue)
        }
    }

    // Value validation
    onValueChanged: {
        value = Math.max(
            minimumValue,
            Math.min(maximumValue, value)
        )
    }
}

