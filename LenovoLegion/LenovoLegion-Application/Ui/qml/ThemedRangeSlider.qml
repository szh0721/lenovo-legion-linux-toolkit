// SPDX-License-Identifier: GPL-2.0
// Fluent range slider matching ThemedSlider
import QtQuick
import QtQuick.Controls

RangeSlider {
    id: control

    hoverEnabled: true

    component ThemedHandle: Item {
        required property var node

        implicitWidth: 20
        implicitHeight: 20

        Rectangle {
            anchors.centerIn: parent
            width: 16
            height: 16
            radius: 8
            color: control.enabled ? theme.sliderHandle : theme.disabledBackground
            border.width: 1
            border.color: control.enabled ? theme.groupBorder : theme.inputDisabledBorder

            Rectangle {
                anchors.centerIn: parent
                width: node.pressed ? 7 : node.hovered ? 11 : 9
                height: width
                radius: width / 2
                color: control.enabled ? (node.hovered || node.pressed ? theme.accentHover : theme.accent) : theme.disabledText

                Behavior on width { NumberAnimation { duration: 90 } }
            }
        }
    }

    background: Rectangle {
        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        implicitWidth: 200
        implicitHeight: 4
        width: control.availableWidth
        height: implicitHeight

        radius: 2
        color: control.enabled ? theme.sliderGroove : theme.inputDisabledBackground

        Rectangle {
            x: control.first.visualPosition * parent.width
            width: (control.second.visualPosition - control.first.visualPosition) * parent.width
            height: parent.height

            radius: 2
            color: control.enabled ? theme.accent : theme.inputDisabledBorder
        }
    }

    first.handle: ThemedHandle {
        node: control.first
        x: control.leftPadding + control.first.visualPosition * (control.availableWidth - width)
        y: control.topPadding + (control.availableHeight - height) / 2
    }

    second.handle: ThemedHandle {
        node: control.second
        x: control.leftPadding + control.second.visualPosition * (control.availableWidth - width)
        y: control.topPadding + (control.availableHeight - height) / 2
    }
}
