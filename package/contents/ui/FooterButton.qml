import QtQuick
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami

// Square icon button for the footer (settings / files / power)
Rectangle {
    id: btn

    property string iconName: ""
    property string tooltip: ""
    property color textColor: Kirigami.Theme.textColor
    property color bgColor: "transparent"
    property color accentColor: "transparent"

    signal clicked()

    Accessible.role: Accessible.Button
    Accessible.name: btn.tooltip.length > 0 ? btn.tooltip : btn.iconName

    implicitWidth: Math.round(Kirigami.Units.gridUnit * 2.2)
    implicitHeight: implicitWidth
    radius: Plasmoid.configuration.tileRadius
    readonly property color hoverColor: Qt.tint(btn.bgColor, Qt.rgba(btn.accentColor.r, btn.accentColor.g, btn.accentColor.b, 0.25))
    readonly property color pressedColor: Qt.darker(btn.hoverColor, 1.15)
    color: mouse.pressed ? btn.pressedColor
         : mouse.containsMouse ? btn.hoverColor
         : "transparent"

    Kirigami.Icon {
        anchors.centerIn: parent
        source: btn.iconName
        color: btn.textColor
        implicitWidth: Kirigami.Units.iconSizes.smallMedium
        implicitHeight: Kirigami.Units.iconSizes.smallMedium
    }

    MouseArea {
        id: mouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: btn.clicked()
    }
}
