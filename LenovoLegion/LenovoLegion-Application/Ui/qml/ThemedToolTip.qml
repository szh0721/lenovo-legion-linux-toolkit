// SPDX-License-Identifier: GPL-2.0
// Compact Fluent tooltip card with soft shadow and clean typography
import QtQuick
import QtQuick.Controls

ToolTip {
    id: control

    property int  maxWidth: 360
    property bool styled: false

    leftPadding: 12
    rightPadding: 12
    topPadding: 8
    bottomPadding: 8

    function format(text) {
        const escape = value => value.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
        const dim    = String(theme.subtext)
        const lines  = text.split("\n")
        const result = []

        for (let i = 0; i < lines.length; ++i) {
            const line = lines[i]

            if (line.trim().length === 0) {
                result.push("<font size=\"1\">&nbsp;</font>")
                continue
            }

            if (i === 0 && lines.length > 1 && line.length <= 50 && !line.trim().endsWith(".")) {
                result.push("<b>" + escape(line) + "</b>")
                continue
            }

            const pair = line.match(/^([A-Za-z●][\w ()\/.\-–+]{0,30}):\s+(.+)$/)

            if (pair !== null) {
                result.push(pair[2].length < 40 ? "<font color=\"" + dim + "\">" + escape(pair[1]) + ":</font> " + escape(pair[2])
                                                : "<b>" + escape(pair[1]) + ":</b> " + escape(pair[2]))
                continue
            }

            result.push(escape(line))
        }

        return result.join("<br>")
    }

    contentItem: Item {
        implicitWidth: Math.min(label.implicitWidth, control.maxWidth)
        implicitHeight: label.implicitHeight

        Text {
            id: label

            width: parent.width
            text: control.styled ? control.text : control.format(control.text)
            textFormat: Text.StyledText
            font.pixelSize: Math.max(11, theme.fontPixelSize - 1)
            color: theme.text
            wrapMode: Text.Wrap
            lineHeight: 1.2
        }
    }

    background: Item {
        Rectangle {
            anchors.fill: parent
            anchors.topMargin: 4
            anchors.leftMargin: 1
            anchors.rightMargin: -1
            anchors.bottomMargin: -4
            radius: theme.radius
            color: "#000000"
            opacity: theme.dark ? 0.35 : 0.14
        }

        Rectangle {
            anchors.fill: parent
            radius: theme.radius
            color: theme.popupBackground
            border.width: 1
            border.color: theme.groupBorder
        }
    }
}
