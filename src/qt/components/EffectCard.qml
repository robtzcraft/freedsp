
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var modelData
    property int providedWidth

    width: providedWidth
    height: 44
    radius: 13
    color: mouseArea.containsMouse ? '#303136' : '#25262A'

    Behavior on color { ColorAnimation { duration: 130 } }

    Rectangle {
        visible: modelData.kind === 'category' && modelData.name === sidebar.currentCategory
        width: 4
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        radius: 4
        color: '#9255FF'
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 15
        anchors.rightMargin: 14
        spacing: 13

        Text {
            text: modelData.icon
            color: '#A9ABB3'
            font.pixelSize: 24
            Layout.preferredWidth: 30
            horizontalAlignment: Text.AlignHCenter
        }

        ColumnLayout {
            spacing: 3
            Layout.fillWidth: true

            Text {
                text: modelData.name
                color: '#E0E0E4'
                font.pixelSize: 14
                font.weight: Font.Medium
                Layout.fillWidth: true
                elide: Text.ElideRight
            }

            Text {
                visible: modelData.kind === 'effect'
                text: modelData.category || ''
                color: '#888A93'
                font.pixelSize: 11
            }
        }

        Text {
            visible: modelData.kind === 'category'
            text: '›'
            color: '#A7A9B0'
            font.pixelSize: 25
        }
    }
                    
    MouseArea {
        id: mouseArea
        
        property point pressPosition
        property bool wasDragged: false
        
        anchors.fill: root
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        preventStealing: true

        onPressed: function( mouse ) {
            pressPosition = Qt.point(mouse.x, mouse.y)
            wasDragged = false
        }

        onPositionChanged: function(mouse) {
            if( !pressed || modelData.kind !== 'effect' ) return
            
            let distance = Math.hypot( mouse.x - pressPosition.x, mouse.y - pressPosition.y )

            if( distance > Qt.styleHints.startDragDistance ) {
                wasDragged = true
                let position = mapToItem( sidebar.parent, mouse.x, mouse.y )
                sidebar.effectDragChanged( modelData, position.x, position.y, true )
            }
        }

        onReleased: function( mouse ) {
            if( wasDragged ) {
                let position = mapToItem( sidebar.parent, mouse.x, mouse.y )
                sidebar.effectDragChanged( modelData, position.x, position.y, false )
            }
        }

        onClicked: {
            if( wasDragged ) return
            if( modelData.kind === 'category' ) {
                sidebar.navigate( 'effects', modelData.name, 1 )
            } else if( modelData.kind === 'back' ) {
                sidebar.navigate( 'categories', '', -1 )
            } else if ( modelData.kind === 'effect' ) {
                sidebar.effectRequested( modelData )
            }
        }
    }
}
