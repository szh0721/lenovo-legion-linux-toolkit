// SPDX-License-Identifier: GPL-2.0
// Fluent segmented / pivot sub-tab bar
import QtQuick
import QtQuick.Controls

TabBar {
    id: control

    spacing: 4
    padding: 4

    background: Rectangle {
        radius: theme.radius
        color: theme.groupBackground
        border.width: 1
        border.color: theme.groupBorder
    }
}
