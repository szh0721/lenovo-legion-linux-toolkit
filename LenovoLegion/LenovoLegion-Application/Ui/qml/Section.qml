// SPDX-License-Identifier: GPL-2.0
// Modern Fluent card container: flat elevated surface, subtle 1px hairline border, clean internal header row,
// optional checkable toggle, reset-to-defaults button, unavailable state and ApplyBar.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

GroupBox {
    id: section

    property DataSource source
    property bool       applyBar: false
    property var        presets: []      // buttons of the ApplyBar, see ApplyBar.presets
    property string     presetLabel: qsTr("Preset")
    property bool       checkable: false // toggle in the header, e.g. opens a detail window
    property bool       checked: false
    property url        titleIcon        // icon before the title (Lenovo Legion)

    // Optional overrides of card colors (undefined = theme)
    property var        titleColor: undefined
    property var        backgroundColor: undefined

    default property alias content: fields.data

    // Values with a default which are not Fields (CpuGrid: governor/EPP), reset by resetExtraDefaults
    property bool       extraDefaults: false
    property bool       extraAtDefault: true
    signal resetExtraDefaults()

    function defaultFields() {
        const result = []
        const search = item => {
            for (const child of item.children) {
                if (child.isField === true) {
                    if (child.resettable)
                        result.push(child)
                } else {
                    search(child)
                }
            }
        }

        search(fields)
        return result
    }

    readonly property bool resetOffered: extraDefaults || defaultFields().length > 0
    readonly property bool atDefaults: extraAtDefault && defaultFields().every(field => field.fieldModel.isDefault)

    function resetToDefaults() {
        if (source !== null)
            source.beginChanges()

        for (const field of defaultFields())
            field.fieldModel.resetToDefault()

        if (extraDefaults)
            resetExtraDefaults()

        if (source !== null)
            source.endChanges()
    }

    property Item       settingsPage: null
    readonly property bool pageApply: settingsPage !== null && settingsPage.changeBar

    readonly property bool inPageColumns: settingsPage !== null && settingsPage.columns > 1 && parent === settingsPage.grid

    Layout.fillHeight: inPageColumns
    Layout.preferredWidth: inPageColumns ? 1 : -1
    Layout.horizontalStretchFactor: inPageColumns ? 1 : -1

    property bool       stretchContent: false
    property Item       notificationHost: null

    property bool       showUnavailable: true
    readonly property bool unavailable: showUnavailable && source !== null && source.dataType.length > 0 && !source.available

    property bool       hideWhenAbsent: false
    visible: !(hideWhenAbsent && source !== null && source.hardwareAbsent)

    readonly property string unavailableReason: {
        if (source === null)
            return ""

        if (typeof appState !== "undefined" && appState !== null && !appState.connected)
            return qsTr("Not connected to the daemon")

        if (source.moduleError.length > 0)
            return source.moduleError

        const error = source.lastError.replace(/^[A-Za-z]+:\s*/, "")
        const reason = error.length > 0 ? error.charAt(0).toUpperCase() + error.slice(1) : ""

        if (source.hardwareAbsent && reason.length > 0)
            return reason

        if (source.platform === "lenovo")
            return qsTr("Requires the Lenovo Legion kernel driver (lenovo_legion)")

        return reason.length > 0 ? reason : qsTr("The daemon provides no data for this group")
    }

    Component.onCompleted: {
        for (let item = parent; item !== null; item = item.parent) {
            if (settingsPage === null && item.isSettingsPage === true)
                settingsPage = item

            if (item.isNotificationHost === true) {
                notificationHost = item
                break
            }
        }
    }

    property int    errorTimeout: 10000
    property string shownError: ""

    Connections {
        target: section.source
        ignoreUnknownSignals: true

        function onFailed(message) {
            if (section.notificationHost !== null) {
                section.notificationHost.notify(section.title, message)
                return
            }

            section.shownError = message
            errorTimer.restart()
        }
    }

    Timer {
        id: errorTimer

        interval: section.errorTimeout
        onTriggered: section.shownError = ""
    }

    Layout.fillWidth: true

    palette.window:            theme.window
    palette.windowText:        theme.text
    palette.text:              theme.text
    palette.base:              theme.base
    palette.alternateBase:     theme.groupBackground
    palette.button:            theme.base
    palette.buttonText:        theme.text
    palette.highlight:         theme.accent
    palette.highlightedText:   theme.accentText
    palette.mid:               theme.groupBorder
    palette.dark:              theme.groupBorder
    palette.disabled.text:       theme.disabledText
    palette.disabled.windowText: theme.disabledText
    palette.disabled.buttonText: theme.disabledText
    palette.disabled.button:     theme.disabledBackground

    readonly property bool hasTitle: title.length > 0

    padding: 14
    topInset: 0
    topPadding: hasTitle ? titleBar.height + 12 : 14

    // Fluent card frame: crisp 1px border, flat elevated card fill
    background: Rectangle {
        border.color: theme.groupBorder
        border.width: 1
        radius: theme.radius
        color: section.backgroundColor !== undefined ? section.backgroundColor : theme.groupBackground
    }

    // Internal card header with subtle bottom divider
    label: Item {
        id: titleBar

        visible: section.hasTitle
        x: 0
        y: 0
        width: section.width
        implicitWidth: titleRow.implicitWidth + 28
        implicitHeight: section.hasTitle ? titleRow.implicitHeight + 20 : 0
        height: implicitHeight

        RowLayout {
            id: titleRow

            z: 1
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: 14
            anchors.rightMargin: 14
            spacing: 8

            Rectangle {
                id: indicator

                visible: section.checkable
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: 16
                implicitHeight: 16
                radius: 4
                color: section.checked ? theme.accent : "transparent"
                border.width: 1.5
                border.color: section.checked ? theme.accent : theme.subtext

                Text {
                    anchors.centerIn: parent
                    visible: section.checked
                    text: "✓"
                    font.pixelSize: 11
                    font.bold: true
                    color: theme.accentText
                }
            }

            Image {
                Layout.alignment: Qt.AlignVCenter
                visible: section.titleIcon.toString().length > 0
                source: section.titleIcon
                Layout.preferredWidth: 16
                Layout.preferredHeight: 16
                sourceSize: Qt.size(32, 32)
                fillMode: Image.PreserveAspectFit
                smooth: true
            }

            Label {
                id: titleText

                Layout.alignment: Qt.AlignVCenter
                Layout.fillWidth: true
                text: section.title
                color: section.titleColor !== undefined ? section.titleColor : theme.titleText
                font.bold: true
                font.pixelSize: theme.fontPixelSize + 1
                elide: Text.ElideRight
            }

            // Reset button right-aligned in card header
            Rectangle {
                visible: section.resetOffered && !section.unavailable
                Layout.alignment: Qt.AlignVCenter
                implicitWidth: 26
                implicitHeight: 24
                radius: theme.inputRadius
                color: resetArea.containsMouse && !section.atDefaults && section.enabled ? theme.itemHoverBackground : "transparent"

                Label {
                    anchors.centerIn: parent
                    text: "↺"
                    color: !section.enabled || section.atDefaults ? theme.disabledText : theme.subtext
                    font.bold: true
                    font.pixelSize: theme.fontPixelSize + 1
                }

                MouseArea {
                    id: resetArea

                    anchors.fill: parent
                    hoverEnabled: true
                    enabled: section.enabled
                    cursorShape: section.atDefaults ? Qt.ArrowCursor : Qt.PointingHandCursor
                    onClicked: if (!section.atDefaults) section.resetToDefaults()
                }

                ThemedToolTip {
                    visible: resetArea.containsMouse
                    delay: 400
                    text: section.atDefaults ? qsTr("All values are at defaults") : qsTr("Reset to defaults (applied by Apply)")
                }
            }
        }

        // Subtle header divider
        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            anchors.leftMargin: 1
            anchors.rightMargin: 1
            height: 1
            color: theme.groupBorder
            opacity: 0.75
        }

        MouseArea {
            anchors.fill: parent
            enabled: section.checkable
            cursorShape: Qt.PointingHandCursor
            onClicked: section.checked = !section.checked
        }
    }

    ColumnLayout {
        width: parent.width
        height: parent.height
        spacing: 8

        ColumnLayout {
            id: fields

            Layout.fillWidth: true
            Layout.fillHeight: section.stretchContent
            spacing: 8
            visible: !section.unavailable
        }

        RowLayout {
            Layout.fillWidth: true
            Layout.topMargin: 4
            Layout.bottomMargin: 4
            visible: section.unavailable
            spacing: 12

            Rectangle {
                Layout.alignment: Qt.AlignTop
                implicitWidth: 32
                implicitHeight: 32
                radius: 16
                color: "transparent"
                border.width: 1.5
                border.color: theme.disabledText

                TintedIcon {
                    anchors.centerIn: parent
                    width: 16
                    height: 16
                    source: "qrc:/ui/icons/plug.svg"
                    color: theme.disabledText
                }
            }

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Not available")
                    font.bold: true
                    color: theme.text
                }

                Label {
                    Layout.fillWidth: true
                    text: section.unavailableReason
                    color: theme.subtext
                    wrapMode: Text.Wrap
                }
            }
        }

        Item {
            Layout.fillHeight: !section.stretchContent
        }

        Label {
            Layout.fillWidth: true

            visible: section.shownError.length > 0 && section.source !== null && !section.unavailable && (section.enabled || section.source.available)
            text: section.shownError
            color: theme.danger
            wrapMode: Text.Wrap
        }

        ApplyBar {
            Layout.fillWidth: true

            visible: section.applyBar && !section.unavailable && (!section.pageApply || section.presets.length > 0)
            source: section.source
            presets: section.presets
            presetLabel: section.presetLabel
            showApply: !section.pageApply
        }
    }
}
