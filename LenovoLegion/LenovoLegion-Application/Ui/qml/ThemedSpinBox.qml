// SPDX-License-Identifier: GPL-2.0
// Fluent SpinBox supporting signed integers (e.g. Min/Max Value Offset -255..255)
import QtQuick
import QtQuick.Controls

SpinBox {
    id: spin

    hoverEnabled: true

    contentItem: TextInput {
        z: 2
        text: spin.textFromValue(spin.value, spin.locale)
        font.pixelSize: theme.fontPixelSize
        color: spin.enabled ? theme.text : theme.disabledText
        selectionColor: theme.accent
        selectedTextColor: theme.accentText
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        readOnly: !spin.editable
        validator: spin.validator
        inputMethodHints: Qt.ImhFormattedNumbersOnly
    }

    up.indicator: Rectangle {
        x: spin.mirrored ? 0 : parent.width - width
        height: parent.height
        implicitWidth: 28
        implicitHeight: 32
        radius: theme.inputRadius
        color: spin.up.pressed ? theme.listItemSelected
             : spin.up.hovered && spin.enabled ? theme.itemHoverBackground : "transparent"

        Text {
            anchors.centerIn: parent
            text: "+"
            font.pixelSize: theme.fontPixelSize + 1
            color: spin.enabled ? theme.text : theme.disabledText
        }
    }

    down.indicator: Rectangle {
        x: spin.mirrored ? parent.width - width : 0
        height: parent.height
        implicitWidth: 28
        implicitHeight: 32
        radius: theme.inputRadius
        color: spin.down.pressed ? theme.listItemSelected
             : spin.down.hovered && spin.enabled ? theme.itemHoverBackground : "transparent"

        Text {
            anchors.centerIn: parent
            text: "−"
            font.pixelSize: theme.fontPixelSize + 1
            color: spin.enabled ? theme.text : theme.disabledText
        }
    }

    background: Rectangle {
        implicitWidth: 132
        implicitHeight: 32

        radius: theme.inputRadius
        color: spin.enabled ? theme.base : theme.inputDisabledBackground
        border.width: 1
        border.color: !spin.enabled ? theme.inputDisabledBorder
                    : spin.activeFocus ? theme.accent
                    : spin.hovered ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.55) : theme.groupBorder
    }
}
