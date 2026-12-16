// SPDX-License-Identifier: GPL-2.0
// Fluent slider with clean track and WinUI3 concentric circular handle (horizontal and vertical)
import QtQuick
import QtQuick.Controls

Slider {
    id: control

    hoverEnabled: true

    background: Rectangle {
        x: control.leftPadding + (control.horizontal ? 0 : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal ? (control.availableHeight - height) / 2 : 0)

        implicitWidth: control.horizontal ? 200 : 4
        implicitHeight: control.horizontal ? 4 : 200
        width: control.horizontal ? control.availableWidth : implicitWidth
        height: control.horizontal ? implicitHeight : control.availableHeight

        radius: 2
        color: control.enabled ? theme.sliderGroove : theme.inputDisabledBackground

        Rectangle {
            x: 0
            y: control.horizontal ? 0 : control.visualPosition * parent.height
            width: control.horizontal ? control.visualPosition * parent.width : parent.width
            height: control.horizontal ? parent.height : parent.height - y

            radius: 2
            color: control.enabled ? theme.accent : theme.inputDisabledBorder
        }
    }

    handle: Item {
        x: control.leftPadding + (control.horizontal ? control.visualPosition * (control.availableWidth - width) : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.horizontal ? (control.availableHeight - height) / 2 : control.visualPosition * (control.availableHeight - height))

        implicitWidth: 22
        implicitHeight: 22

        Rectangle {
            anchors.centerIn: parent
            width: 18
            height: 18
            radius: 9
            color: control.enabled ? theme.sliderHandle : theme.disabledBackground
            border.width: 1
            border.color: control.enabled ? theme.groupBorder : theme.inputDisabledBorder

            Rectangle {
                anchors.centerIn: parent
                width: control.pressed ? 8 : control.hovered ? 12 : 10
                height: width
                radius: width / 2
                color: control.enabled ? (control.hovered || control.pressed ? theme.accentHover : theme.accent) : theme.disabledText

                Behavior on width { NumberAnimation { duration: 90 } }
            }
        }
    }
}
