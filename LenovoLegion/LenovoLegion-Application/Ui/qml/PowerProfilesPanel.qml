// SPDX-License-Identifier: GPL-2.0
// LLT-style Power Mode selector card with subtle mode-colored accents and Custom Mode shortcut
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

Section {
    id: panel

    signal configureCustomRequested()

    title: qsTr("Power Mode")
    titleIcon: "qrc:/images/icons/LenovoLegionIco.png"
    font.pixelSize: theme.fontPixelSize

    source: DataSource {
        id: power

        dataType: "POWER_PROFILE"
        autoApply: true
    }

    enabled: power.available

    Label {
        Layout.fillWidth: true
        visible: !power.available
        text: power.moduleError.length > 0 ? power.moduleError : qsTr("Requires the Lenovo Legion kernel driver")
        color: theme.modified
        font.bold: true
        wrapMode: Text.Wrap
        horizontalAlignment: Text.AlignHCenter
    }

    readonly property FieldModel profile:    (power.field("current_value", power.revision))
    readonly property var        choices:    profile !== null ? profile.choices : []
    readonly property var        acRequired: power.repeatedValues("ac_required_profiles", power.revision)
    readonly property var        active: {
        for (const choice of choices)
            if (profile.value === choice.value)
                return choice
        return null
    }

    function profileColor(choice) {
        if (choice === null)
            return theme.accent
        switch (choice.value) {
        case 1:   return "#4cc2ff"   // Quiet
        case 2:   return "#94a3b8"   // Balanced
        case 3:   return "#ef4444"   // Performance
        case 224: return "#f59e0b"   // Extreme
        case 255: return "#a855f7"   // Custom
        default:  return choice.color !== undefined ? choice.color : theme.accent
        }
    }

    // Active mode summary banner
    RowLayout {
        Layout.fillWidth: true
        visible: power.available && panel.active !== null
        spacing: 10

        Rectangle {
            implicitWidth: 10
            implicitHeight: 10
            radius: 5
            color: panel.profileColor(panel.active)
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 0

            Label {
                text: qsTr("Active mode")
                font.pixelSize: theme.fontPixelSize - 2
                color: theme.subtext
            }

            Label {
                text: panel.active !== null ? panel.active.text : ""
                font.bold: true
                font.pixelSize: theme.fontPixelSize + 3
                color: theme.text
            }
        }

        ThemedButton {
            visible: panel.active !== null && panel.active.value === 255
            text: qsTr("Custom Settings →")
            onClicked: panel.configureCustomRequested()
        }
    }

    // Mode selection tiles (2-column grid matching LLT feel)
    GridLayout {
        Layout.fillWidth: true
        Layout.topMargin: 4
        visible: power.available
        columns: 2
        columnSpacing: 8
        rowSpacing: 8

        Repeater {
            model: panel.choices

            delegate: AbstractButton {
                id: card

                required property var modelData

                readonly property bool  selected:  panel.active !== null && panel.active.value === modelData.value
                readonly property bool  needsAc:   panel.acRequired.indexOf(modelData.value) >= 0
                readonly property color modeColor: panel.profileColor(modelData)

                Layout.fillWidth: true
                Layout.preferredWidth: 1
                implicitHeight: 42
                hoverEnabled: true
                enabled: panel.profile !== null && !panel.profile.readonly && !needsAc

                HoverHandler { id: cardHover }

                ThemedToolTip {
                    visible: card.needsAc && cardHover.hovered
                    delay: 400
                    text: qsTr("Needs the AC power adapter")
                }

                onClicked: if (!selected) panel.profile.value = modelData.value

                background: Rectangle {
                    radius: theme.inputRadius
                    color: !card.enabled ? theme.inputDisabledBackground
                         : card.selected ? Qt.rgba(card.modeColor.r, card.modeColor.g, card.modeColor.b, theme.dark ? 0.22 : 0.14)
                         : card.hovered ? theme.cardHover : theme.base
                    border.width: card.selected ? 1.5 : 1
                    border.color: !card.enabled ? theme.inputDisabledBorder
                                : card.selected ? card.modeColor
                                : card.hovered ? Qt.rgba(card.modeColor.r, card.modeColor.g, card.modeColor.b, 0.55) : theme.groupBorder
                }

                contentItem: RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 12
                    anchors.rightMargin: 12
                    spacing: 9

                    Rectangle {
                        Layout.alignment: Qt.AlignVCenter
                        implicitWidth: 9
                        implicitHeight: 9
                        radius: 4.5
                        color: card.modeColor
                        opacity: card.enabled ? 1.0 : 0.35
                    }

                    Label {
                        Layout.fillWidth: true
                        Layout.alignment: Qt.AlignVCenter
                        text: card.modelData.text
                        font.bold: card.selected
                        color: !card.enabled ? theme.disabledText : theme.text
                        elide: Text.ElideRight
                    }

                    Label {
                        Layout.alignment: Qt.AlignVCenter
                        visible: card.selected
                        text: "✓"
                        font.bold: true
                        color: card.modeColor
                    }
                }
            }
        }
    }

    // On-battery notice
    Rectangle {
        Layout.fillWidth: true
        visible: power.available && panel.acRequired.length > 0
        implicitHeight: batteryNotice.implicitHeight + 14
        radius: theme.inputRadius
        color: Qt.rgba(theme.warning.r, theme.warning.g, theme.warning.b, 0.10)
        border.width: 1
        border.color: Qt.rgba(theme.warning.r, theme.warning.g, theme.warning.b, 0.35)

        RowLayout {
            id: batteryNotice
            anchors.fill: parent
            anchors.margins: 8
            spacing: 8

            TintedIcon {
                Layout.preferredWidth: 15
                Layout.preferredHeight: 15
                source: "qrc:/ui/icons/plug-off.svg"
                color: theme.warning
            }

            Label {
                Layout.fillWidth: true
                text: qsTr("On battery — dimmed modes require the AC adapter.")
                font.pixelSize: theme.fontPixelSize - 1
                color: theme.subtext
                wrapMode: Text.Wrap
            }
        }
    }

    Rectangle {
        Layout.fillWidth: true
        Layout.topMargin: 2
        implicitHeight: 1
        visible: power.available && power.value("custom_fnq_enabled.supported", power.revision) === true
        color: theme.groupBorder
        opacity: 0.7
    }

    Field {
        source: power
        path: "custom_fnq_enabled.current_value"
        labelAfter: true
    }
}
