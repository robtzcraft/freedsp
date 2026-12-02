
import QtQuick
import QtQuick.Window
import QtQuick.Layouts
import QtQuick.Controls

import "."
import "../components/"
import "../sections/"
import "../pages/"
import '../pages/settings/'

ApplicationWindow {
    id: root
    title: qsTr( "FreeDSP" )

    /* API */
    property string windowId: "main"

    readonly property int fixedWidth: 1024
    readonly property int fixedHeight: 640
    readonly property string backgroundColor: '#343434'

    width: 1024
    minimumWidth: 1024
    height: 640
    minimumHeight: 640
    visible: true
    color: backgroundColor

    Component.onCompleted: {
        console.log( "window:main deployed" );
    }

    header: Header {
        id: header
        width: fixedWidth
        rootRef: root
    }

    Body { anchors.fill: parent }

    footer: FooterSection {
        id: footer
        width: fixedWidth
    }

    Loader {
        id: settings_loader
        active: false
        sourceComponent: Settings { id: settings_component; parentRef: settings_loader }
        onLoaded: {
            item.closed.connect( ( ) => {
                active = false
            } )
        }
    }

}

