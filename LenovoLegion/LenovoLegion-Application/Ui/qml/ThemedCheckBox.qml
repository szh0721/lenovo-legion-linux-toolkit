// SPDX-License-Identifier: GPL-2.0
// Fluent CheckBox
import QtQuick
import QtQuick.Controls

CheckBox {
    id: control

    property color textColor: enabled ? theme.text : theme.disabledText

    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: 18
        implicitHeight: 18

        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        radius: 4
        color: !control.enabled ? theme.inputDisabledBackground
             : control.checked ? (control.hovered ? theme.accentHover : theme.accent)
             : (control.hovered ? theme.cardHover : theme.base)
        border.width: control.checked && control.enabled ? 0 : 1
        border.color: !control.enabled ? theme.inputDisabledBorder
                    : control.hovered ? theme.accent : theme.groupBorder

        Text {
            anchors.centerIn: parent
            visible: control.checkState !== Qt.Unchecked
            text: control.checkState === Qt.PartiallyChecked ? "–" : "✓"
            font.bold: true
            font.pixelSize: 12
            color: control.enabled ? theme.accentText : theme.disabledText
        }
    }

    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        font: control.font
        color: control.textColor
        verticalAlignment: Text.AlignVCenter
    }
}
