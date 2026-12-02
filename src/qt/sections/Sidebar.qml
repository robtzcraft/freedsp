
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import '../components/'

Rectangle {
    id: sidebar
    Layout.preferredWidth: 260
    Layout.minimumWidth: 230
    Layout.maximumWidth: 300
    color: "#151619"

    signal effectRequested(var effect)
    signal effectDragChanged( var effect, real x, real y, bool active )

    property string viewMode: "categories"
    property string currentCategory: ''
    property string pendingMode: ''
    property string pendingCategory: ''
    property int slideDirection: 1
    property var categories: [
        { name: "Dynamics", icon: "〰" },
        { name: "Distortion", icon: "∿" },
        { name: "Modulation", icon: "∿" },
        { name: "Delay", icon: "◷" },
        { name: "Reverb", icon: "∿" },
        { name: "EQ", icon: "▥" },
        { name: "Utility", icon: "⚒" }
    ]
    property var allEffects: [
        { name: "Compressor", category: "Dynamics", icon: "〰" },
        { name: "Noise Gate", category: "Dynamics", icon: "∿" },
        { name: "Limiter", category: "Dynamics", icon: "〰" },

        { name: "Overdrive", category: "Distortion", icon: "∿" },
        { name: "Distortion", category: "Distortion", icon: "∿" },
        { name: "Fuzz", category: "Distortion", icon: "∿" },
        { name: "Metal", category: "Distortion", icon: "∿" },

        { name: "Chorus", category: "Modulation", icon: "〰" },
        { name: "Flanger", category: "Modulation", icon: "∿" },
        { name: "Phaser", category: "Modulation", icon: "∿" },
        { name: "Tremolo", category: "Modulation", icon: "〰" },

        { name: "Analog Delay", category: "Delay", icon: "◷" },
        { name: "Digital Delay", category: "Delay", icon: "◷" },

        { name: "Hall Reverb", category: "Reverb", icon: "∿" },
        { name: "Plate Reverb", category: "Reverb", icon: "∿" },

        { name: "Graphic EQ", category: "EQ", icon: "▥" },
        { name: "Parametric EQ", category: "EQ", icon: "▥" },

        { name: 'Transposer', category: "Utility", icon: "⌁" }
    ]
    property var displayItems: []

    function refreshItems() {
        let result = []
        if (viewMode === "categories") {
            for (let category of categories) {
                result.push({
                    kind: "category",
                    name: category.name,
                    icon: category.icon
                })
            }
        } else if (viewMode === "effects") {
            result.push({
                kind: "back",
                name: "All Effects",
                icon: "‹"
            })
            for (let effect of allEffects) {
                if (effect.category === currentCategory) {
                    result.push({
                        kind: "effect",
                        name: effect.name,
                        category: effect.category,
                        icon: effect.icon
                    })
                }
            }
        } else if( viewMode === 'search' ) {
            let query = searchField.text.toLowerCase( ).trim( )
            if( query.length > 0 ) {
                for( let effect of allEffects ) {
                    if( effect.name.toLowerCase( ).includes( query ) || effect.category.toLowerCase( ).includes( query ) ) {
                        result.push( {
                            kind: 'effect',
                            name: effect.name,
                            category: effect.category,
                            icon: effect.icon
                        } )
                    }
                }
            }
        }
        displayItems = result
    }

    function navigate(mode, category, direction) {
        pendingMode = mode
        pendingCategory = category
        slideDirection = direction
        navigationAnimation.restart()
    }

    SequentialAnimation {
        id: navigationAnimation

        NumberAnimation {
            target: effectsList
            property: "opacity"
            to: 0
            duration: 110
        }

        ScriptAction {
            script: {
                sidebar.viewMode = sidebar.pendingMode
                sidebar.currentCategory = sidebar.pendingCategory

                sidebar.refreshItems()

                effectsList.x = sidebar.slideDirection * 25
            }
        }

        ParallelAnimation {

            NumberAnimation {
                target: effectsList
                property: "x"
                to: 0
                duration: 190
                easing.type: Easing.OutCubic
            }

            NumberAnimation {
                target: effectsList
                property: "opacity"
                to: 1
                duration: 190
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 18
        spacing: 18

        Text {
            text: "Effects"
            color: "#E6E6E9"
            font.pointSize: 12
            font.weight: 600
            Layout.fillWidth: true
            Layout.alignment: Qt.AlignHCenter
        }

        TextField {
            id: searchField
            Layout.fillWidth: true
            Layout.preferredHeight: 38
            placeholderText: 'Search'
            color: "#E5E5E8"
            placeholderTextColor: "#777980"
            font.pointSize: 10
            leftPadding: 42
            background: Rectangle {
                radius: 12
                color: "#202125"
            }

            Text {
                anchors.left: parent.left
                anchors.leftMargin: 14
                anchors.verticalCenter: parent.verticalCenter
                text: '⌕'
                color: '#858890'
                font.pixelSize: 23
            }

            onTextChanged: {
                if( text.length > 0 ) {
                    viewMode = 'search'
                    refreshItems( )
                } else {
                    if( viewMode === 'search' ) navigate( 'categories', '', -1 )
                }
            }
        }

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            clip: true

            ListView {
                id: effectsList
                anchors.fill: parent
                spacing: 9
                model: sidebar.displayItems
                interactive: true
                boundsBehavior: Flickable.StopAtBounds

                delegate: EffectCard {
                    id: effectCard
                    providedWidth: effectsList.width
                }
            }

            Text {
                anchors.centerIn: parent
                visible: sidebar.viewMode === 'search' && sidebar.displayItems.length === 0
                text: 'No effects found'
                color: '#777980'
                font.pixelSize: 13
            }
        }
    }

    Component.onCompleted: refreshItems( )
}

