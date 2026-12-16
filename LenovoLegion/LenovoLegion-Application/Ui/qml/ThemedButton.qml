// SPDX-License-Identifier: GPL-2.0
// Fluent push button: clean subtle border for secondary actions, accent fill for primary/checked actions
import QtQuick
import QtQuick.Controls

Button {
    id: button

    property bool primary: false

    leftPadding: 14
    rightPadding: 14
    topPadding: 6
    bottomPadding: 6
    hoverEnabled: true

    background: Rectangle {
        implicitWidth: 84
        implicitHeight: 32

        radius: theme.inputRadius
        color: !button.enabled ? theme.disabledBackground
             : button.primary || button.checked ? (button.down ? theme.accentPressed : button.hovered ? theme.accentHover : theme.accent)
             : button.down ? theme.listItemSelected
             : button.hovered ? theme.itemHoverBackground : theme.buttonBackground
        border.width: 1
        border.color: !button.enabled ? theme.inputDisabledBorder
                    : button.primary || button.checked ? (button.hovered ? theme.accentHover : theme.accent)
                    : button.hovered ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.55) : theme.groupBorder
    }

    contentItem: Text {
        text: button.text
        font.bold: button.primary || button.checked
        font.pixelSize: theme.fontPixelSize
        color: !button.enabled ? theme.disabledText
             : (button.primary || button.checked) ? theme.accentText : theme.buttonText
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignVCenter
    }
}
