
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import '../components/'

Item {
    id: body
    Layout.fillHeight: true
    Layout.fillWidth: true
    property var draggedEffect: null
    RowLayout {
        id: mainLayout
        anchors.fill: parent
        spacing: 0
        Sidebar {
            id: sidebar
            Layout.fillHeight: true
            onEffectRequested: function( effect ) { effectCanvas.addEffect( effect ) }
            onEffectDragChanged: function(effect, x, y, active) {
                if (active) {
                    body.draggedEffect = effect
                    dragPreview.x = x - dragPreview.width / 2
                    dragPreview.y = y - dragPreview.height / 2
                    dragPreview.visible = true
                } else {
                    dragPreview.visible = false
                    // Convert coordinates to canvas space
                    let position = effectCanvas.mapFromItem( body, x, y )
                    if (
                        position.x >= 0 &&
                        position.x <= effectCanvas.width &&
                        position.y >= 0 &&
                        position.y <= effectCanvas.height
                    ) { effectCanvas.addEffect( effect ) }
                    body.draggedEffect = null
                }
            }
        }

        EffectCanvas {
            id: effectCanvas
            Layout.fillWidth: true
            Layout.fillHeight: true
            onEffectSelected: function( effect ) { console.log( "Selected:", effect.name ) }
            onEffectRemoved: function( effect ) { console.log( "Removed:", effect.name ) }
            onChainChanged: function( chain ) { console.log( "Chain updated:", chain.length ) }
        }
    }

    // ----------------------------------
    // FLOATING EFFECT CARD
    // ----------------------------------

    Rectangle {
        id: dragPreview
        visible: false
        width: 145
        height: 105
        radius: 14
        z: 100
        color: "#292B32"
        border.width: 2
        border.color: body.draggedEffect ? effectCanvas.getEffectColor( body.draggedEffect.category ) : "#FFFFFF"
        opacity: 0.92

        Text {
            anchors.centerIn: parent
            text: body.draggedEffect ? body.draggedEffect.name : ''
            color: "#FFFFFF"
            font.pixelSize: 15
            font.weight: Font.Medium
        }
    }
}

