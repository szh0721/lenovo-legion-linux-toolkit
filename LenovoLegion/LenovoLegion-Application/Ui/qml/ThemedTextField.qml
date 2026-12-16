// SPDX-License-Identifier: GPL-2.0
// Fluent TextField with crisp subtle border and bottom accent focus line
import QtQuick
import QtQuick.Controls

TextField {
    id: control

    leftPadding: 10
    rightPadding: 10
    hoverEnabled: true

    color: !enabled ? theme.disabledText : theme.text
    selectionColor: theme.accent
    selectedTextColor: theme.accentText
    placeholderTextColor: theme.disabledText

    background: Rectangle {
        implicitWidth: 200
        implicitHeight: 32

        radius: theme.inputRadius
        color: control.enabled ? theme.base : theme.inputDisabledBackground
        border.width: 1
        border.color: !control.enabled ? theme.inputDisabledBorder
                    : control.activeFocus ? theme.accent
                    : control.hovered ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.55) : theme.groupBorder
    }
}
