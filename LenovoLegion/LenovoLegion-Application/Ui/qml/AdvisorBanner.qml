// SPDX-License-Identifier: GPL-2.0
// Power assistant (UiDesign.md 9): one line with the main effective values of the settings and the number of the
// findings in the color of the worst one, a click opens the effective values and the findings (AdvisorPanel) above
// it. Independent of the pages, data from "advisor".
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: banner

    // Colors of the severities (Advisor::Severity: 0 info, 1 warning, 2 conflict), also used by AdvisorPanel
    readonly property var severityColors: ["#58a6ff", "#ffb347", "#e5534b"]
    readonly property color stateColor: advisor.worst >= 0 ? severityColors[advisor.worst] : "#3fb950"

    readonly property string findingsText: {
        const parts = []

        if (advisor.conflicts > 0) parts.push(advisor.conflicts === 1 ? qsTr("1 conflict") : qsTr("%1 conflicts").arg(advisor.conflicts))
        if (advisor.warnings > 0)  parts.push(advisor.warnings === 1 ? qsTr("1 warning") : qsTr("%1 warnings").arg(advisor.warnings))
        if (advisor.infos > 0)     parts.push(advisor.infos === 1 ? qsTr("1 note") : qsTr("%1 notes").arg(advisor.infos))

        return parts.length > 0 ? parts.join(" · ") : qsTr("No problems")
    }

    visible: advisor.enabled
    implicitHeight: 36
    radius: theme.radius
    color: hover.hovered ? theme.cardHover : theme.groupBackground
    border.width: 1
    border.color: panel.opened ? theme.accent : theme.groupBorder

    HoverHandler {
        id: hover
    }

    TapHandler {
        onTapped: panel.opened ? panel.close() : panel.open()
    }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 0
        anchors.rightMargin: 10
        spacing: 8

        // Stripe in the color of the worst finding (green: nothing found)
        Rectangle {
            Layout.fillHeight: true
            Layout.preferredWidth: 5
            radius: 2
            color: banner.stateColor
        }

        TintedIcon {
            Layout.preferredWidth: 16
            Layout.preferredHeight: 16
            source: "qrc:/ui/icons/information.svg"
            color: banner.stateColor
        }

        Label {
            text: qsTr("Power assistant")
            font.bold: true
            color: hover.hovered ? theme.itemHoverText : theme.text
        }

        // The main effective values, the findings without them
        Label {
            Layout.fillWidth: true
            text: advisor.headline.length > 0 ? advisor.headline : advisor.summary
            elide: Text.ElideRight
            color: theme.subtext
        }

        // Number of the findings in the color of the worst one
        Label {
            visible: advisor.headline.length > 0
            text: banner.findingsText
            font.pixelSize: theme.fontPixelSize - 1
            color: banner.stateColor
            padding: 2
            leftPadding: 8
            rightPadding: 8

            background: Rectangle {
                radius: height / 2
                color: "transparent"
                border.width: 1
                border.color: banner.stateColor
            }
        }

        Label {
            text: panel.opened ? "▾" : "▴"
            color: theme.disabledText
        }
    }

    AdvisorPanel {
        id: panel

        severityColors: banner.severityColors
        fixDialog: fixDialog
        // Above the banner over the whole width, at most half of the window high
        width: banner.width
        y: -height - 6
        maximumHeight: banner.Window.height > 0 ? banner.Window.height * 0.5 : 400
    }

    FixDialog {
        id: fixDialog
    }
}
