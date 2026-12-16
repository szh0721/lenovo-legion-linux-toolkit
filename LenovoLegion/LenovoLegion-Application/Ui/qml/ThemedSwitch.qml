// SPDX-License-Identifier: GPL-2.0
// WinUI3 / Fluent pill toggle switch
import QtQuick
import QtQuick.Controls

Switch {
    id: control

    hoverEnabled: true

    indicator: Rectangle {
        implicitWidth: 40
        implicitHeight: 20

        x: control.leftPadding
        y: control.topPadding + (control.availableHeight - height) / 2

        radius: height / 2
        color: !control.enabled ? theme.inputDisabledBackground
             : control.checked ? (control.hovered ? theme.accentHover : theme.accent)
             : (control.hovered ? theme.cardHover : "transparent")
        border.width: control.checked && control.enabled ? 0 : 1.5
        border.color: !control.enabled ? theme.inputDisabledBorder
                    : control.hovered ? theme.text : theme.subtext

        Behavior on color { ColorAnimation { duration: 120 } }

        Rectangle {
            readonly property real thumbSize: control.hovered && control.enabled ? 14 : 12

            x: control.checked ? parent.width - width - 4 : 4
            anchors.verticalCenter: parent.verticalCenter

            width: thumbSize
            height: thumbSize
            radius: width / 2
            color: !control.enabled ? theme.disabledText
                 : control.checked ? theme.accentText : theme.text

            Behavior on x { NumberAnimation { duration: 120; easing.type: Easing.OutCubic } }
            Behavior on width { NumberAnimation { duration: 100 } }
            Behavior on height { NumberAnimation { duration: 100 } }
        }
    }

    contentItem: Item {
        implicitWidth: control.indicator.implicitWidth
        implicitHeight: control.indicator.implicitHeight
    }
}
