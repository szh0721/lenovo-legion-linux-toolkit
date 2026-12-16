// SPDX-License-Identifier: GPL-2.0
// Fluent pill sub-tab button with subtle accent bottom indicator
import QtQuick
import QtQuick.Controls

TabButton {
    id: control

    readonly property bool selected: TabBar.tabBar !== null && TabBar.index === TabBar.tabBar.currentIndex

    property bool   available: true
    property string reason
    property url    functionIcon
    property url    iconSource
    property string hint
    property bool   groupStart: false

    readonly property bool grayed: !enabled || !available

    width: implicitWidth
    hoverEnabled: true

    topPadding: 7
    bottomPadding: 7
    leftPadding: 14 + (groupStart ? 10 : 0)
    leftInset: groupStart ? 10 : 0
    rightPadding: 14

    readonly property color textColor: control.grayed && !control.selected ? theme.disabledText
                                     : control.selected ? theme.text
                                     : control.hovered ? theme.text : theme.subtext

    contentItem: Row {
        spacing: 7

        TintedIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.functionIcon.toString().length > 0
            width: 15
            height: 15
            source: control.functionIcon
            color: control.selected ? theme.accent : control.textColor
        }

        Text {
            anchors.verticalCenter: parent.verticalCenter
            text: control.text
            font.bold: control.selected
            font.pixelSize: theme.fontPixelSize
            color: control.textColor
        }

        Image {
            anchors.verticalCenter: parent.verticalCenter
            visible: control.iconSource.toString().length > 0
            source: control.iconSource
            width: 13
            height: 13
            sourceSize: Qt.size(26, 26)
            fillMode: Image.PreserveAspectFit
            smooth: true
            opacity: control.grayed && !control.selected ? 0.45 : 0.9
        }
    }

    background: Rectangle {
        implicitHeight: 34
        radius: theme.inputRadius
        color: control.selected ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, theme.dark ? 0.16 : 0.12)
             : control.hovered ? theme.itemHoverBackground : "transparent"

        Rectangle {
            visible: control.selected
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 2
            width: Math.max(18, parent.width - 20)
            height: 2.5
            radius: 1.25
            color: theme.accent
        }
    }

    ThemedToolTip {
        readonly property string tip: control.available ? control.hint : (control.hint.length > 0 ? control.hint + "\n" : "") + control.reason

        visible: control.hovered && tip.length > 0
        delay: 450
        text: tip
    }
}
