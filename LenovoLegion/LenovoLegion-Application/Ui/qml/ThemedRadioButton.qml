// SPDX-License-Identifier: GPL-2.0
// Fluent RadioButton
import QtQuick
import QtQuick.Controls

RadioButton {
    id: control

    property color textColor: theme.text

    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: 18
        implicitHeight: 18

        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        radius: width / 2
        color: !control.enabled ? theme.inputDisabledBackground
             : control.checked ? theme.accent
             : (control.hovered ? theme.cardHover : theme.base)
        border.width: control.checked && control.enabled ? 0 : 1
        border.color: !control.enabled ? theme.inputDisabledBorder
                    : control.hovered ? theme.accent : theme.groupBorder

        Rectangle {
            anchors.centerIn: parent
            visible: control.checked
            width: 8
            height: 8
            radius: 4
            color: control.enabled ? theme.accentText : theme.disabledText
        }
    }

    contentItem: Text {
        leftPadding: control.indicator.width + control.spacing
        text: control.text
        font: control.font
        color: control.enabled ? control.textColor : theme.disabledText
        verticalAlignment: Text.AlignVCenter
    }
}
