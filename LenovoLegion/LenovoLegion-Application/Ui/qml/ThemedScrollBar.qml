// SPDX-License-Identifier: GPL-2.0
// Sleek thin Fluent ScrollBar
import QtQuick
import QtQuick.Controls

ScrollBar {
    id: control

    padding: 2
    minimumSize: horizontal ? 30 / Math.max(width, 1) : 30 / Math.max(height, 1)
    hoverEnabled: true

    contentItem: Rectangle {
        implicitWidth: control.horizontal ? 30 : (control.hovered || control.pressed ? 8 : 6)
        implicitHeight: control.horizontal ? (control.hovered || control.pressed ? 8 : 6) : 30

        radius: Math.min(implicitWidth, implicitHeight) / 2
        color: control.pressed ? theme.accent
             : control.hovered ? theme.subtext : theme.groupBorder
        opacity: control.policy === ScrollBar.AlwaysOn || control.size < 1.0 ? 0.9 : 0.0
    }

    background: Item {
        implicitWidth: control.horizontal ? 100 : 12
        implicitHeight: control.horizontal ? 12 : 100
    }
}
