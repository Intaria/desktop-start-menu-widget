import QtQuick
import QtQuick.Layouts
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

// Pinned-app tile: icon with a label underneath (Windows 11 "Pinned" grid)
Item {
    id: tile

    property alias iconSource: icon.source
    property alias text: label.text
    property bool showLabel: true
    property int iconSize: 40
    property color textColor: Kirigami.Theme.textColor
    property color hoverColor: Qt.rgba(textColor.r, textColor.g, textColor.b, 0.08)
    property real radius: 4
    property real fontScale: 1
    property bool highlighted: false
    property bool draggable: false
    property bool dragging: false

    signal clicked()
    signal contextRequested(var item)
    signal dragMoved(real x, real y)
    signal dragEnded()

    Accessible.role: Accessible.Button
    Accessible.name: tile.text

    Rectangle {
        anchors.fill: parent
        anchors.margins: 2
        radius: tile.radius
        color: (mouse.containsMouse || tile.highlighted || tile.dragging) ? tile.hoverColor : "transparent"
    }

    ColumnLayout {
        anchors.centerIn: parent
        opacity: tile.dragging ? 0.35 : 1
        width: parent.width - Kirigami.Units.smallSpacing * 2
        spacing: Kirigami.Units.smallSpacing

        Kirigami.Icon {
            id: icon
            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: Kirigami.Units.gridUnit / 3
            implicitWidth: tile.iconSize
            implicitHeight: tile.iconSize
        }
        PlasmaComponents.Label {
            id: label
            visible: tile.showLabel
            Layout.fillWidth: true
            Layout.preferredHeight: label.lineCount > 0 ? label.implicitHeight / label.lineCount * 2 : label.implicitHeight
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
            maximumLineCount: 2
            elide: Text.ElideRight
            color: tile.textColor
            font.pointSize: (Kirigami.Theme.defaultFont.pointSize - 1) * tile.fontScale
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton
        pressAndHoldInterval: 350
        cursorShape: tile.dragging ? Qt.ClosedHandCursor : Qt.PointingHandCursor

        // While reordering, keep the list from scrolling instead
        preventStealing: tile.dragging

        property real pressX: 0
        property real pressY: 0
        property bool suppressClick: false

        onClicked: (m) => {
            if (m.button === Qt.RightButton)
                tile.contextRequested(tile)
            else if (!tile.dragging && !mouse.suppressClick)
                tile.clicked()
        }
        onPressed: (m) => {
            mouse.pressX = m.x
            mouse.pressY = m.y
            mouse.suppressClick = false
        }
        onPressAndHold: (m) => {
            if (m.button === Qt.LeftButton && !tile.dragging) {
                mouse.suppressClick = true
                tile.contextRequested(tile)
            }
        }
        onPositionChanged: (m) => {
            if (!tile.dragging && tile.draggable && mouse.pressed
                    && (Math.abs(m.x - mouse.pressX) > Qt.styleHints.startDragDistance
                        || Math.abs(m.y - mouse.pressY) > Qt.styleHints.startDragDistance)) {
                tile.dragging = true
                mouse.suppressClick = true
            }
            if (tile.dragging)
                tile.dragMoved(m.x, m.y)
        }
        onReleased: {
            if (tile.dragging) {
                tile.dragging = false
                tile.dragEnded()
            }
        }
    }

    PlasmaComponents.ToolTip.text: label.truncated ? label.text : ""
    PlasmaComponents.ToolTip.visible: mouse.containsMouse && label.truncated
    PlasmaComponents.ToolTip.delay: 600
}
