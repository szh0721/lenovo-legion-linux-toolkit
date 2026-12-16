// SPDX-License-Identifier: GPL-2.0
// Modern Fluent CPU thread card supporting P/E cores, multi-CCD dies (C0/C1/...), disabled threads,
// AMD Prefcore ranking badge, header control, subtitle, and per-thread body controls.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: card

    property int    cpu: 0
    property string kind: "P"              // P, E, D (disabled), C0, C1, C2, C3 (multi-CCD)
    property string subtitle: ""
    property string details: ""            // card tooltip
    property bool   modified: false        // pending unsaved change
    property string badgeText: ""          // e.g. "★ 236" or "206" (AMD Prefcore ranking)
    property bool   badgeHighlight: false  // true for top-tier preferred cores

    default property alias content: body.data
    property alias  headerContent: header.data

    readonly property var kindColor: ({
        "P":  "#4cc2ff",
        "E":  "#818cf8",
        "C0": "#4cc2ff",
        "C1": "#f59e0b",
        "C2": "#3fb950",
        "C3": "#a855f7",
        "D":  theme.disabledText
    })

    readonly property color stripeColor: kindColor[kind] !== undefined ? kindColor[kind] : theme.accent

    implicitHeight: column.implicitHeight + 18
    radius: theme.radius
    color: cardHover.hovered ? theme.listItemHover : theme.listItemBackground
    border.width: 1
    border.color: card.modified ? Qt.rgba(theme.modified.r, theme.modified.g, theme.modified.b, 0.7)
                : cardHover.hovered ? Qt.rgba(stripeColor.r, stripeColor.g, stripeColor.b, 0.45)
                : theme.listItemBorder
    opacity: kind === "D" ? 0.58 : 1.0

    HoverHandler {
        id: cardHover
    }

    ThemedToolTip {
        visible: cardHover.hovered && card.details.length > 0
        delay: 600
        text: card.details
    }

    // Left semantic stripe (CCD / Core type)
    Rectangle {
        x: 1
        y: 8
        width: 3.5
        height: Math.max(12, card.height - 16)
        radius: 1.75
        color: card.stripeColor
    }

    ColumnLayout {
        id: column

        x: 13
        y: 9
        width: card.width - 22
        spacing: 5

        RowLayout {
            Layout.fillWidth: true
            spacing: 6

            Rectangle {
                visible: card.modified
                implicitWidth: 7
                implicitHeight: 7
                radius: 3.5
                color: theme.modified
            }

            Label {
                text: "CPU " + card.cpu
                font.bold: true
                color: card.modified ? theme.modified : theme.listText
            }

            // AMD Prefcore ranking pill
            Rectangle {
                visible: card.badgeText.length > 0
                implicitHeight: 18
                implicitWidth: badgeLabel.implicitWidth + 10
                radius: 9
                color: card.badgeHighlight
                     ? Qt.rgba(theme.warning.r, theme.warning.g, theme.warning.b, theme.dark ? 0.22 : 0.16)
                     : Qt.rgba(theme.subtext.r, theme.subtext.g, theme.subtext.b, 0.14)
                border.width: 1
                border.color: card.badgeHighlight
                            ? Qt.rgba(theme.warning.r, theme.warning.g, theme.warning.b, 0.55)
                            : Qt.rgba(theme.subtext.r, theme.subtext.g, theme.subtext.b, 0.28)

                Label {
                    id: badgeLabel
                    anchors.centerIn: parent
                    text: card.badgeText
                    font.pixelSize: Math.max(10, theme.fontPixelSize - 3)
                    font.bold: card.badgeHighlight
                    color: card.badgeHighlight ? theme.warning : theme.subtext
                }
            }

            Item {
                Layout.fillWidth: true
            }

            RowLayout {
                id: header
                spacing: 6
            }
        }

        Label {
            Layout.fillWidth: true
            visible: card.subtitle.length > 0
            text: card.subtitle
            color: theme.subtext
            font.pixelSize: Math.max(11, theme.fontPixelSize - 2)
            elide: Text.ElideRight
        }

        ColumnLayout {
            id: body

            Layout.fillWidth: true
            spacing: 4
            visible: children.length > 0
        }
    }
}
