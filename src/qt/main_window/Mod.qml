
import "."
import "../components/"

import QtQuick
import QtQuick.Window
import QtQuick.Layouts

Window {
    id: root
    title: "FreeDSP"

    width: 1050
    height: 720
    visible: true

    color: 'white'

    Pedal {
        id: pedal
        anchors.centerIn: parent
        width: 250
        height: 430
        Knob {
            anchors.centerIn: pedal
            width: 120
            height: 120
            value: 50
        }
    }
}
