
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: canvas
    color: "#101114"
    clip: true
    Layout.fillWidth: true
    Layout.fillHeight: true

    signal effectSelected( var effect )
    signal effectRemoved( var effect )
    signal chainChanged( var chain )

    property var effects: [ {
        name: "Compressor",
        category: "Dynamics",
        color: "#777D89",
        icon: "∿",
        enabled: true
    } ]
    property int selectedIndex: -1
    property int cardWidth: 145
    property int cardHeight: 150
    property int cardSpacing: 18
    property bool showFades: true

    function getEffectColor( category ) {
        switch( category ) {
            case "Dynamics": return "#222222"
            case "Distortion": return "#DDDDDD"
            case "Modulation": return "#FFFFFF"
            case "Delay": return "#1E1E1E"
            case "Reverb": return "#00BDAA"
            case "EQ": return "#4C8FF1"
            default: return "#999999"
        }
    }

    function addEffect( effect ) {
        if( !effect ) return
        let updated = effects.slice( )
        let newEffect = {
            name: effect.name,
            category: effect.category,
            color: getEffectColor( effect.category ),
            icon: effect.icon || "∿",
            enabled: true
        }
        updated.push( newEffect )
        effects = updated
        selectedIndex = updated.length - 1
        effectSelected( newEffect )
        chainChanged( effects )
        Qt.callLater( function( ) {
            flickable.contentX = Math.max( 0, flickable.contentWidth - flickable.width )
        } )
    }

    function selectEffect( index ) {
        if ( index < 0 || index >= effects.length ) return
        selectedIndex = index
        effectSelected( effects[ index ] )
    }

    function toggleEffect( index ) {
        if ( index < 0 || index >= effects.length ) return
        let updated = effects.slice( )
        updated[ index ] = Object.assign( { }, updated[ index ], { enabled: !updated[ index ].enabled } )
        effects = updated
        chainChanged( effects )
    }

    function removeEffect( index ) {
        if(index < 0 || index >= effects.length) return
        let removed = effects[index]
        let wasSelected = index === selectedIndex
        let updated = effects.slice( )
        updated.splice( index, 1 )
        effects = updated
        
        if( updated.length === 0 ) {
            selectedIndex = -1
            effectRemoved( removed )
            chainChanged( effects )
            return
        }

        if( wasSelected ) {
            selectedIndex = Math.min( index, updated.length - 1 )
            effectSelected( updated[ selectedIndex ] )
        } else if( index < selectedIndex ) {
            selectedIndex--
        }
        effectRemoved( removed )
        chainChanged( effects )
    }

    function moveEffect( fromIndex, toIndex ) {
        if( fromIndex < 0 || toIndex < 0 || fromIndex >= effects.length || toIndex >= effects.length || fromIndex === toIndex ) return

        let selectedEffect = selectedIndex >= 0 ? effects[selectedIndex] : null
        let updated = effects.slice( )
        let movedEffect = updated.splice( fromIndex, 1 )[ 0 ]

        updated.splice( toIndex, 0, movedEffect )
        effects = updated
        selectedIndex = selectedEffect ? updated.indexOf( selectedEffect ) : -1
        
        if( selectedIndex >= 0 ) effectSelected( updated[ selectedIndex ] )
        chainChanged( effects )

        Qt.callLater( function( ) {
            ensureVisible( toIndex )
        } )
    }

    function calculateDropIndex(card) {
        let position = card.mapToItem( effectsRow, card.width / 2 + card.dragHandler.translation.x, card.height / 2 )
        let step = cardWidth + cardSpacing
        let index = Math.floor( position.x / step )
        return Math.max( 0, Math.min(index, effects.length - 1 ) )
    }

    function ensureVisible( index ) {
        let card = index * ( cardWidth + cardSpacing ) + 12
        let left = flickable.contentX
        let right = left + flickable.width
        if( card < left ) {
            flickable.contentX = card
        } else if( card + cardWidth > right ) {
            flickable.contentX = card + cardWidth - flickable.width
        }
    }

    RowLayout {
        anchors.fill: parent
        spacing: 0

        Item {
            Layout.preferredWidth: 90
            Layout.fillHeight: true
            Rectangle {
                anchors.centerIn: parent
                width: 65
                height: 65
                radius: 35
                color: "#191B20"
                border.color: "#626772"
                border.width: 1.5
                Text {
                    anchors.centerIn: parent
                    text: "♬"
                    font.pixelSize: 32
                    color: "#D1D3D9"
                }
            }
        }

        Item {
            id: effectsArea
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            Flickable {
                id: flickable
                anchors.fill: parent
                clip: true
                contentWidth: Math.max(
                    flickable.width,
                    effectsRow.width + 24
                )
                contentHeight: height
                boundsBehavior: Flickable.StopAtBounds
                flickableDirection: Flickable.HorizontalFlick
                maximumFlickVelocity: 1800
                flickDeceleration: 2500
                Row {
                    id: effectsRow
                    x: 12
                    y: (flickable.height - height) / 2
                    height: canvas.cardHeight
                    spacing: canvas.cardSpacing
                    Repeater {
                        model: canvas.effects
                        delegate: Rectangle {
                            id: effectCard
                            required property int index
                            required property var modelData
                            width: canvas.cardWidth
                            height: canvas.cardHeight
                            radius: 17
                            z: isDragging ? 20 : 1
                            property bool isDragging: false
                            property bool isHovered: false
                            property real dragStartX: 0
                            color: Qt.darker( modelData.color, modelData.enabled ? 3.0 : 4.5 )
                            border.width: canvas.selectedIndex === index ? 2 : 1.5
                            border.color: canvas.selectedIndex === index ? modelData.color : "#454851"
                            opacity: isDragging ? 0.65 : modelData.enabled ? 1.0 : 0.48
                            scale: isDragging ? 1.04 : isHovered ? 1.015 : 1.0

                            Behavior on x {
                                NumberAnimation {
                                    duration: 220
                                    easing.type: Easing.OutCubic
                                }
                            }

                            Behavior on border.color {
                                ColorAnimation { duration: 180 }
                            }

                            Behavior on opacity {
                                NumberAnimation { duration: 150 }
                            }

                            Behavior on scale {
                                NumberAnimation {
                                    duration: 130
                                    easing.type: Easing.OutCubic
                                }
                            }
                            transform: Translate { x: effectCard.dragHandler.active ? effectCard.dragHandler.translation.x : 0 }

                            Drag.active: dragHandler.active
                            Drag.source: effectCard
                            Drag.hotSpot.x: width / 2
                            Drag.hotSpot.y: height / 2

                            DragHandler {
                                id: dragHandler
                                target: null
                                xAxis.enabled: true
                                yAxis.enabled: false
                                onActiveChanged: {
                                    if( active ) {
                                        effectCard.dragStartX = effectCard.x
                                        effectCard.isDragging = true
                                        flickable.interactive = false
                                    } else {
                                        let targetIndex = canvas.calculateDropIndex( effectCard )
                                        effectCard.isDragging = false
                                        flickable.interactive = true
                                        canvas.moveEffect( effectCard.index, targetIndex )
                                    }
                                }
                            }

                            Rectangle {
                                anchors.fill: parent
                                radius: parent.radius
                                color: "transparent"
                                border.width: 1
                                border.color: modelData.color
                                opacity: canvas.selectedIndex === index ? 0.55 : 0

                                Behavior on opacity {
                                    NumberAnimation { duration: 180 }
                                }
                            }

                            ColumnLayout {
                                anchors.fill: parent
                                anchors.margins: 13
                                spacing: 8
                                // Header
                                RowLayout {
                                    Layout.fillWidth: true
                                    spacing: 5
                                    Text {
                                        text: modelData.icon
                                        color: modelData.color
                                        font.pixelSize: 36
                                        Layout.fillWidth: true
                                    }

                                    Rectangle {
                                        width: 27
                                        height: 27
                                        radius: 8
                                        color: deleteArea.containsMouse ? "#71383D" : "#353238"
                                        Text {
                                            anchors.centerIn: parent
                                            text: "×"
                                            color: "#E6A0A5"
                                            font.pixelSize: 20
                                        }

                                        MouseArea {
                                            id: deleteArea
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            onClicked: { canvas.removeEffect( effectCard.index ) }
                                        }
                                    }

                                    Rectangle {
                                        width: 30
                                        height: 30
                                        radius: 15
                                        color: "#353740"
                                        Text {
                                            anchors.centerIn: parent
                                            text: "⏻"
                                            font.pixelSize: 19
                                            color: modelData.enabled ? "#F0F0F2" : '#777A83'
                                        }

                                        MouseArea {
                                            anchors.fill: parent
                                            onClicked: { canvas.toggleEffect( effectCard.index ) }
                                        }
                                    }
                                }

                                Item {
                                    Layout.fillHeight: true
                                }

                                Text {
                                    text: modelData.name
                                    color: "#F0F0F2"
                                    font.pixelSize: 15
                                    font.weight: Font.Medium
                                    Layout.fillWidth: true
                                    elide: Text.ElideRight
                                }

                                Text {
                                    text: modelData.category
                                    color: "#A5A8B1"
                                    font.pixelSize: 12
                                    Layout.fillWidth: true
                                    elide: Text.ElideRight
                                }
                            }

                            TapHandler {
                                onTapped: { canvas.selectEffect( effectCard.index ) }
                            }

                            HoverHandler {
                                onHoveredChanged: { effectCard.isHovered = hovered }
                            }
                        }
                    }
                }

                Behavior on contentX {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }
            }

            Rectangle {
                visible: canvas.showFades
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 35
                z: 5
                enabled: false
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop {
                        position: 0.0
                        color: "#101114"
                    }
                    GradientStop {
                        position: 1.0
                        color: "#00101114"
                    }
                }
            }

            Rectangle {
                visible: canvas.showFades
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 35
                z: 5
                enabled: false
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop {
                        position: 0.0
                        color: "#00101114"
                    }

                    GradientStop {
                        position: 1.0
                        color: "#101114"
                    }
                }
            }
        }

        Item {
            Layout.preferredWidth: 90
            Layout.fillHeight: true
            Rectangle {
                anchors.centerIn: parent
                width: 65
                height: 65
                radius: 35
                color: "#191B20"
                border.color: "#626772"
                border.width: 1.5

                Text {
                    anchors.centerIn: parent
                    text: "♧"
                    font.pixelSize: 30
                    color: "#D1D3D9"
                }
            }
        }
    }

    Component.onCompleted: { if( effects.length > 0 ) selectedIndex = -1 }
}

