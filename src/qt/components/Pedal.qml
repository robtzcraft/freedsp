import QtQuick

Rectangle {
    id: root

    property color backgroundColor: "#252a34"
    property int cornerRadius: 16

    color: backgroundColor
    radius: cornerRadius

    implicitWidth: 180
    implicitHeight: 180
}
