import QtQuick
import org.kde.plasma.plasmoid
import QtQuick.Layouts
import org.kde.plasma.components as PlasmaComponents
import org.kde.kirigami as Kirigami

// Small rounded button, e.g. "All apps ›" / "‹ Back"
Rectangle {
    id: btn

    property string text: ""
    property string iconName: ""
    property bool iconFirst: false
    property color textColor: Kirigami.Theme.textColor
    property color bgColor: "transparent"
    property color accentColor: "transparent"
    property real fontScale: 1

    signal clicked()

    Accessible.role: Accessible.Button
    Accessible.name: btn.text

    implicitHeight: Math.round(Kirigami.Units.gridUnit * 1.6)
    implicitWidth: content.implicitWidth + Kirigami.Units.largeSpacing * 2
    radius: Plasmoid.configuration.tileRadius
    readonly property color hoverColor: Qt.tint(btn.bgColor, Qt.rgba(btn.accentColor.r, btn.accentColor.g, btn.accentColor.b, 0.25))
    readonly property color pressedColor: Qt.darker(btn.hoverColor, 1.15)
    color: mouse.pressed ? btn.pressedColor
         : mouse.containsMouse ? btn.hoverColor
         : btn.bgColor

    RowLayout {
        id: content
        anchors.centerIn: parent
        spacing: Kirigami.Units.smallSpacing
        layoutDirection: btn.iconFirst ? Qt.LeftToRight : Qt.RightToLeft

        Kirigami.Icon {
            visible: btn.iconName.length > 0
            source: btn.iconName
            implicitWidth: Kirigami.Units.iconSizes.small
            implicitHeight: Kirigami.Units.iconSizes.small
            color: btn.textColor
            isMask: true
        }
        PlasmaComponents.Label {
            visible: btn.text.length > 0
            text: btn.text
            color: btn.textColor
            font.pointSize: Kirigami.Theme.defaultFont.pointSize * btn.fontScale
        }
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: btn.clicked()
    }
}
