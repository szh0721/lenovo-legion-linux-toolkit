// SPDX-License-Identifier: GPL-2.0
// Fluent list item delegate with WinUI3 left pill selection bar
import QtQuick
import QtQuick.Controls

ItemDelegate {
    id: control

    property bool selected: false

    implicitHeight: 36
    leftPadding: 12
    rightPadding: 12
    hoverEnabled: true

    contentItem: Text {
        text: control.text
        font.pixelSize: theme.fontPixelSize
        font.bold: control.selected
        color: control.selected ? theme.listSelectedText
             : control.hovered ? theme.listSelectedText : theme.listText
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        radius: theme.inputRadius
        color: control.selected ? theme.listItemSelected
             : control.hovered ? theme.listItemHover : theme.listItemBackground
        border.width: 1
        border.color: control.selected ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.5)
                    : theme.listItemBorder

        Rectangle {
            visible: control.selected
            x: 2
            anchors.verticalCenter: parent.verticalCenter
            width: 3
            height: parent.height - 14
            radius: 1.5
            color: theme.accent
        }
    }
}
