// SPDX-License-Identifier: GPL-2.0
// Page of the generic GUI (toolbar page "Settings"): appearance (theme cards with a preview), the application
// (appSettings: tray, logging; saved at once to LenovoLegionGui.ini) and the daemon (DAEMON_SETTINGS: apply / save the
// settings, logging; the daemon replaces its settings by the whole message, so all values are always sent), Save
// Current Configuration, Reconnect, Reset to Defaults. Questions in ConfirmDialog, results in Notifications.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

SettingsPage {
    id: page

    title: ""
    changeBar: false
    columnWidth: 560

    DataSource {
        id: daemon

        dataType: "DAEMON_SETTINGS"
    }

    function daemonValue(path) {
        return daemon.available && daemon.value(path, daemon.revision) === true
    }

    // All settings of the daemon with the changes (the daemon replaces its settings by the message)
    function sendDaemon(changes, done) {
        const values = {
            "apply_settings_on_start": daemonValue("apply_settings_on_start"),
            "save_settings_on_exit":   daemonValue("save_settings_on_exit"),
            "debug_logging":           daemonValue("debug_logging"),
            "trace_logging":           daemonValue("trace_logging")
        }

        for (const key in changes)
            values[key] = changes[key]

        if (!daemon.sendCommand(values)) {
            notifications.notify(qsTr("Daemon"), daemon.lastError.length > 0 ? daemon.lastError : qsTr("The daemon did not accept the settings"))
            daemon.reload()
            return
        }

        if (done !== undefined)
            notifications.notify(qsTr("Daemon"), done, "success")
    }

    // The categories of the desktop notifications are read again after a change of the application settings
    property int notificationsRevision: 0

    // What the notebook has: only its categories of the notifications are shown
    DataSource {
        id: powerProfile

        dataType: "POWER_PROFILE"
    }

    DataSource {
        id: other

        dataType: "OTHER"
    }

    DataSource {
        id: fourZone

        dataType: "KEYBOARD_FOUR_ZONE"
    }

    DataSource {
        id: rgbLogo

        dataType: "RGB_CONTROLLER"
        request: ({ "request_flags": 0x400 })   // REQUEST_LOGO_STATUS
    }

    DataSource {
        id: battery

        dataType: "BATTERY"
    }

    // A category of the notifications the notebook can send (all without the daemon: not known)
    function notificationSupported(category) {
        if (typeof appState === "undefined" || appState === null || !appState.connected)
            return true

        const otherSupported = path => other.available && other.value(path + ".supported", other.revision) === true

        switch (category) {
        case "power-mode":
            return powerProfile.available
        case "keyboard":
            // RGB keyboards, the white keyboard backlight of the firmware (Fn+Space reports its levels)
            return fourZone.available || rgbLogo.available || otherSupported("keyboard_backlight")
        case "camera":
            return otherSupported("camera_power")
        case "fn-lock":
            return otherSupported("fn_lock")
        case "key-lock":
            return otherSupported("touch_pad") || otherSupported("win_key")
        case "logo":
            return rgbLogo.available && rgbLogo.value("logo_status.has_logo", rgbLogo.revision) === true
        case "adapter":
        case "charger":
            return battery.available
        default:
            return true
        }
    }

    Connections {
        target: appSettings

        function onChanged() {
            page.notificationsRevision++
        }
    }

    // Colors of the theme previews (Ui/Theme), No Theme: the system palette
    SystemPalette {
        id: system

        colorGroup: SystemPalette.Active
    }

    readonly property var themes: [
        { value: 4, name: qsTr("Fluent Dark"), hint: qsTr("Modern dark with sky-blue accents (LLT style)"),
          window: "#18181b", group: "#202025", text: "#f4f4f6", accent: "#4cc2ff", accentText: "#0b1218" },
        { value: 3, name: qsTr("Legion Dark"), hint: qsTr("Deep dark with warm amber accents"),
          window: "#1b1b1e", group: "#232327", text: "#f0f0f2", accent: "#ff8c1a", accentText: "#140d04" },
        { value: 1, name: qsTr("Fluent Light"), hint: qsTr("Clean light with blue accents"),
          window: "#f3f4f6", group: "#ffffff", text: "#18181b", accent: "#0067c0", accentText: "#ffffff" },
        { value: 2, name: qsTr("Slate"), hint: qsTr("Soft slate gray with emerald accents"),
          window: "#2c2f33", group: "#33373d", text: "#eceff4", accent: "#4ea86d", accentText: "#0b160f" },
        { value: 0, name: qsTr("System"), hint: qsTr("Follow desktop system palette"),
          window: system.window, group: system.base, text: system.windowText, accent: system.highlight, accentText: system.highlightedText }
    ]

    // Row with a choice: title, description and a combo box of [{text, value}] on the right
    component ChoiceRow: RowLayout {
        id: choiceRow

        property string title
        property string description
        property var    choices: []
        property var    value
        signal selected(var value)

        Layout.fillWidth: true
        Layout.leftMargin: 8
        Layout.rightMargin: 8
        spacing: 12

        ColumnLayout {
            Layout.fillWidth: true
            Layout.preferredWidth: 0
            Layout.minimumWidth: 0
            spacing: 2

            Label {
                Layout.fillWidth: true
                text: choiceRow.title
                font.bold: true
                color: theme.text
                wrapMode: Text.Wrap
            }

            Label {
                Layout.fillWidth: true
                text: choiceRow.description
                color: theme.disabledText
                wrapMode: Text.Wrap
            }
        }

        ThemedComboBox {
            implicitWidth: 150
            model: choiceRow.choices.map(choice => choice.text)
            currentIndex: choiceRow.choices.findIndex(choice => choice.value === choiceRow.value)
            onActivated: index => choiceRow.selected(choiceRow.choices[index].value)
        }
    }

    // Row with a switch: title, description, the whole row toggles
    component SwitchRow: Rectangle {
        id: row

        property string title
        property string description
        property bool   checked
        signal toggled(bool checked)

        Layout.fillWidth: true
        implicitHeight: rowLayout.implicitHeight + 12
        radius: theme.inputRadius
        color: rowHover.hovered && row.enabled ? theme.itemHoverBackground : "transparent"
        opacity: enabled ? 1 : 0.5

        HoverHandler {
            id: rowHover
        }

        // The whole row toggles (over the switch: one toggle per click)
        MouseArea {
            anchors.fill: parent
            z: 1
            enabled: row.enabled
            cursorShape: Qt.PointingHandCursor
            onClicked: row.toggled(!row.checked)
        }

        RowLayout {
            id: rowLayout

            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            spacing: 12

            // The texts wrap, they do not widen the row (the switch stays inside of the group)
            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 0
                Layout.minimumWidth: 0
                spacing: 2

                Label {
                    Layout.fillWidth: true
                    text: row.title
                    font.bold: true
                    color: rowHover.hovered && row.enabled ? theme.itemHoverText : theme.text
                    wrapMode: Text.Wrap
                }

                Label {
                    Layout.fillWidth: true
                    visible: text.length > 0
                    text: row.description
                    color: rowHover.hovered && row.enabled ? theme.itemHoverText : theme.disabledText
                    wrapMode: Text.Wrap
                }
            }

            ThemedSwitch {
                Layout.alignment: Qt.AlignVCenter
                checked: row.checked
            }
        }
    }

    // Title of the page
    Rectangle {
        id: hero

        Layout.fillWidth: true
        Layout.columnSpan: page.columns
        implicitHeight: heroLayout.implicitHeight + 36

        radius: theme.radius
        border.width: theme.styled ? 2 : 1
        border.color: theme.groupBorder
        gradient: Gradient {
            GradientStop { position: 0.0; color: theme.groupBackground }
            GradientStop { position: 1.0; color: theme.styled ? theme.window : theme.groupBackground }
        }
        clip: true

        Rectangle {
            anchors.fill: parent
            anchors.margins: parent.border.width
            radius: parent.radius
            gradient: Gradient {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.22) }
                GradientStop { position: 0.6; color: Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.0) }
            }
        }

        Rectangle {
            x: parent.border.width
            y: parent.radius
            width: 4
            height: parent.height - 2 * parent.radius
            radius: 2
            gradient: Gradient {
                GradientStop { position: 0.0; color: theme.accentHover }
                GradientStop { position: 1.0; color: theme.accent }
            }
        }

        RowLayout {
            id: heroLayout

            anchors.fill: parent
            anchors.margins: 18
            anchors.leftMargin: 28
            spacing: 20

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 4

                Label {
                    text: qsTr("Settings")
                    font.pixelSize: theme.fontPixelSize + 12
                    font.bold: true
                    color: theme.text
                }

                Label {
                    Layout.fillWidth: true
                    text: qsTr("Appearance and behavior of this application and the configuration of the daemon. Changes are saved at once.")
                    color: theme.subtext
                    wrapMode: Text.Wrap
                }
            }

            // Connection to the daemon
            Rectangle {
                id: connectionState

                readonly property color stateColor: daemon.available ? "#3fb950" : "#e5534b"

                implicitWidth: stateRow.implicitWidth + 24
                implicitHeight: stateRow.implicitHeight + 14
                radius: height / 2
                color: Qt.rgba(stateColor.r, stateColor.g, stateColor.b, 0.14)
                border.width: 1
                border.color: stateColor

                Row {
                    id: stateRow

                    anchors.centerIn: parent
                    spacing: 8

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 10
                        height: 10
                        radius: 5
                        color: connectionState.stateColor
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: daemon.available ? qsTr("Daemon connected") : qsTr("Daemon not connected")
                        font.bold: true
                        color: theme.text
                    }
                }
            }
        }
    }

    // Theme cards: a small window in the colors of the theme
    Section {
        Layout.fillWidth: true
        Layout.columnSpan: page.columns
        title: qsTr("Appearance & Language")

        ChoiceRow {
            title: qsTr("Language")
            description: qsTr("Display language of the user interface (switches immediately without restarting).")
            choices: [
                { text: qsTr("System default"), value: "system" },
                { text: "简体中文", value: "zh_CN" },
                { text: "English", value: "en" }
            ]
            value: appSettings.language
            onSelected: value => appSettings.language = value
        }

        Rectangle {
            Layout.fillWidth: true
            Layout.topMargin: 2
            Layout.bottomMargin: 4
            implicitHeight: 1
            color: theme.groupBorder
            opacity: 0.7
        }

        GridLayout {
            Layout.fillWidth: true
            columns: Math.max(1, Math.min(5, Math.floor((width + columnSpacing) / (180 + columnSpacing))))
            columnSpacing: 12
            rowSpacing: 12

            Repeater {
                model: page.themes

                delegate: AbstractButton {
                    id: themeCard

                    required property var modelData

                    readonly property bool current: appSettings.theme === modelData.value

                    // The same width of all cards
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    padding: 10
                    hoverEnabled: true
                    onClicked: appSettings.theme = modelData.value

                    background: Rectangle {
                        radius: theme.radius
                        color: themeCard.hovered ? theme.itemHoverBackground : theme.window
                        border.width: themeCard.current ? 3 : 1
                        border.color: themeCard.current ? theme.accentHover : themeCard.hovered ? theme.accent : theme.groupBorder
                    }

                    contentItem: ColumnLayout {
                        id: cardColumn

                        spacing: 8

                        // Preview: window, title tab, group with lines of text, a button
                        Rectangle {
                            Layout.fillWidth: true
                            implicitHeight: 86
                            radius: 6
                            color: themeCard.modelData.window
                            border.width: 1
                            border.color: Qt.rgba(0, 0, 0, 0.25)
                            clip: true

                            Rectangle {
                                x: 10
                                y: 10
                                width: 54
                                height: 12
                                radius: 3
                                color: themeCard.modelData.accent
                            }

                            Rectangle {
                                x: 10
                                y: 22
                                width: parent.width - 20
                                height: parent.height - 32
                                radius: 4
                                color: themeCard.modelData.group
                                border.width: 1
                                border.color: Qt.rgba(0, 0, 0, 0.15)

                                Column {
                                    x: 8
                                    y: 9
                                    spacing: 6

                                    Repeater {
                                        model: [0.7, 0.5, 0.6]

                                        delegate: Rectangle {
                                            required property real modelData

                                            width: (themeCard.availableWidth - 40) * modelData
                                            height: 4
                                            radius: 2
                                            color: themeCard.modelData.text
                                            opacity: 0.6
                                        }
                                    }
                                }

                                Rectangle {
                                    anchors.right: parent.right
                                    anchors.bottom: parent.bottom
                                    anchors.margins: 8
                                    width: 36
                                    height: 14
                                    radius: 4
                                    color: themeCard.modelData.accent
                                }
                            }
                        }

                        RowLayout {
                            Layout.fillWidth: true
                            spacing: 8

                            ColumnLayout {
                                Layout.fillWidth: true
                                spacing: 0

                                Label {
                                    text: themeCard.modelData.name
                                    font.bold: true
                                    color: themeCard.hovered ? theme.itemHoverText : theme.text
                                }

                                Label {
                                    Layout.fillWidth: true
                                    text: themeCard.modelData.hint
                                    color: themeCard.hovered ? theme.itemHoverText : theme.disabledText
                                    elide: Text.ElideRight
                                }
                            }

                            // Selected theme
                            Rectangle {
                                Layout.alignment: Qt.AlignTop
                                implicitWidth: 20
                                implicitHeight: 20
                                radius: 10
                                visible: themeCard.current
                                color: theme.accent

                                Text {
                                    anchors.centerIn: parent
                                    text: "✓"
                                    font.pixelSize: 12
                                    font.bold: true
                                    color: theme.accentText
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // Application and Daemon: the same width of the columns, not by the length of the texts
    Section {
        Layout.fillWidth: true
        Layout.preferredWidth: 0
        Layout.alignment: Qt.AlignTop
        title: qsTr("Application")

        SwitchRow {
            title: qsTr("Start minimized")
            description: qsTr("Start in the system tray without showing the window.")
            checked: appSettings.startMinimized
            onToggled: value => appSettings.startMinimized = value
        }

        SwitchRow {
            title: qsTr("Minimize to tray on close")
            description: qsTr("Closing the window keeps the application running in the system tray.")
            checked: appSettings.minimizeToTray
            onToggled: value => appSettings.minimizeToTray = value
        }

        SwitchRow {
            title: qsTr("Debug logging")
            description: qsTr("More messages in the log of the application.")
            checked: appSettings.debugLogging
            onToggled: value => appSettings.debugLogging = value
        }

        SwitchRow {
            title: qsTr("Trace logging")
            description: qsTr("All messages in the log of the application (large logs, for bug reports).")
            checked: appSettings.traceLogging
            onToggled: value => appSettings.traceLogging = value
        }
    }

    Section {
        Layout.fillWidth: true
        Layout.preferredWidth: 0
        Layout.alignment: Qt.AlignTop
        title: qsTr("Daemon")
        source: daemon
        // Reconnect stays usable without the connection, the switches are disabled
        showUnavailable: false

        SwitchRow {
            enabled: daemon.available
            title: qsTr("Apply saved settings on start")
            description: qsTr("The daemon applies the saved hardware configuration when it starts (after a reboot).")
            checked: page.daemonValue("apply_settings_on_start")
            onToggled: value => page.sendDaemon({ "apply_settings_on_start": value })
        }

        SwitchRow {
            enabled: daemon.available
            title: qsTr("Save settings on exit")
            description: qsTr("The daemon saves the current hardware configuration when it stops.")
            checked: page.daemonValue("save_settings_on_exit")
            onToggled: value => page.sendDaemon({ "save_settings_on_exit": value })
        }

        SwitchRow {
            enabled: daemon.available
            title: qsTr("Debug logging")
            description: qsTr("More messages in the log of the daemon (journalctl -u lenovo-legion-daemon.service).")
            checked: page.daemonValue("debug_logging")
            onToggled: value => page.sendDaemon({ "debug_logging": value })
        }

        SwitchRow {
            enabled: daemon.available
            title: qsTr("Trace logging")
            description: qsTr("All messages in the log of the daemon.")
            checked: page.daemonValue("trace_logging")
            onToggled: value => page.sendDaemon({ "trace_logging": value })
        }

        // Buttons: next to each other, under each other in a narrow group
        Flow {
            Layout.fillWidth: true
            Layout.topMargin: 6
            spacing: 8

            ThemedButton {
                text: qsTr("Save Current Configuration")
                enabled: daemon.available
                onClicked: confirm.ask(qsTr("Save Configuration"),
                                       qsTr("Save the current hardware configuration (power profile, power limits, fan curve, CPU and GPU settings) to the configuration of the daemon?"),
                                       qsTr("Save"), false, () => page.sendDaemon({ "save_now": true }, qsTr("Current configuration saved")))
            }

            ThemedButton {
                text: qsTr("Reconnect")
                onClicked: {
                    notifications.notify(qsTr("Daemon"), qsTr("Connecting to the daemon again"), "info")
                    appSettings.reconnectDaemon()
                }
            }
        }
    }

    // Notification agent of the session (LenovoLegion-Agent): its own program, it runs also without the application
    Section {
        Layout.fillWidth: true
        Layout.columnSpan: page.columns
        title: qsTr("Notification Agent")

        SwitchRow {
            title: qsTr("Desktop notifications")
            description: qsTr("The agent of your session shows notifications of the desktop, also when the application is not running. Changes made in the application or by a profile are not told.")
            checked: appSettings.desktopNotifications
            onToggled: value => appSettings.desktopNotifications = value
        }

        // Categories of the notifications (the Event of the daemon), saved for the agent
        GridLayout {
            Layout.fillWidth: true
            columns: Math.max(1, Math.min(3, Math.floor((width + columnSpacing) / (320 + columnSpacing))))
            columnSpacing: 12
            rowSpacing: 4

            Repeater {
                model: [
                    { category: "power-mode", title: qsTr("Power mode"),                description: qsTr("Fn+Q or the firmware (e.g. the power adapter) changed the power mode.") },
                    { category: "keyboard",   title: qsTr("Keyboard lighting"),         description: qsTr("Fn+Space and the backlight keys: the preset or the brightness.") },
                    { category: "camera",     title: qsTr("Camera"),                    description: qsTr("The camera switch turned the camera on or off.") },
                    { category: "fn-lock",    title: qsTr("Fn lock"),                   description: qsTr("Fn+Esc.") },
                    { category: "key-lock",   title: qsTr("Touchpad and Windows key"),  description: qsTr("Their keys enabled or disabled them.") },
                    { category: "logo",       title: qsTr("Logo light"),                description: qsTr("The key of the logo light.") },
                    { category: "profile",    title: qsTr("Automatic profiles"),        description: qsTr("A profile loaded by the automatic switching.") },
                    { category: "adapter",    title: qsTr("Low wattage power adapter"), description: qsTr("The performance of the notebook is limited.") },
                    { category: "charger",    title: qsTr("Power adapter"),             description: qsTr("Connected or disconnected (the desktop usually tells it itself).") }
                ]

                // The same width of all columns
                delegate: SwitchRow {
                    required property var modelData

                    Layout.preferredWidth: 1
                    Layout.alignment: Qt.AlignTop
                    visible: page.notificationSupported(modelData.category)
                    enabled: appSettings.desktopNotifications
                    title: modelData.title
                    description: modelData.description
                    checked: page.notificationsRevision >= 0 && appSettings.notificationEnabled(modelData.category)
                    onToggled: value => appSettings.setNotificationEnabled(modelData.category,value)
                }
            }
        }
    }

    // Power assistant (UiDesign.md 9): settings of the GUI
    Section {
        Layout.fillWidth: true
        Layout.columnSpan: page.columns
        title: qsTr("Power Assistant")

        SwitchRow {
            title: qsTr("Show the power assistant")
            description: qsTr("The bar under the pages tells what the settings really give and warns of conflicts, also of changes not applied yet.")
            checked: advisor.enabled
            onToggled: value => advisor.enabled = value
        }

        // Collected by the daemon (module PowerStatistics), saved with the settings of the daemon
        DataSource {
            id: statistics

            dataType: "POWER_STATISTICS"
            interval: 5000      // the number of the collected samples grows
        }

        SwitchRow {
            visible: statistics.available
            title: qsTr("Collect power statistics")
            description: qsTr("The daemon samples the CPU power, temperature and throttling (and the NVIDIA GPU power while the application runs) and keeps the last 10 minutes in memory. The assistant compares them with the settings, the HW monitor shows its history right when it opens. The default is on.")
            checked: statistics.value("enabled", statistics.revision) === true
            onToggled: value => advisor.setStatisticsEnabled(value)
        }

        // How often the daemon samples (saved by the daemon, a change starts the collection again)
        ChoiceRow {
            visible: statistics.available && statistics.value("enabled", statistics.revision) === true
            title: qsTr("Sampling interval")
            description: qsTr("How often the daemon takes a sample. Shorter catches shorter peaks with a little more work of the daemon; a change starts the collection again.")
            choices: [
                { text: qsTr("0.5 s"), value: 500 },
                { text: qsTr("1 s (default)"), value: 1000 },
                { text: qsTr("2 s"), value: 2000 },
                { text: qsTr("5 s"), value: 5000 }
            ]
            value: statistics.value("sample_interval_ms", statistics.revision)
            onSelected: value => statistics.applyValues({ "sample_interval_ms": value })
        }

        // Length of the history of the HW monitor (module HWMon, saved by the daemon)
        DataSource {
            id: hwMonitor

            dataType: "HW_MONITORING"
        }

        ChoiceRow {
            visible: statistics.available && statistics.value("enabled", statistics.revision) === true && hwMonitor.available
            title: qsTr("History of the HW monitor")
            description: qsTr("How long the daemon keeps the history of the charts of the HW monitor (a sample every second); the charts show it when the page opens.")
            choices: [
                { text: qsTr("10 min (default)"), value: 10 },
                { text: qsTr("30 min"), value: 30 }
            ]
            value: hwMonitor.value("history_minutes", hwMonitor.revision)
            onSelected: value => hwMonitor.applyValues({ "history_minutes": value })
        }

        // How often the assistant reads the statistics (setting of the application)
        ChoiceRow {
            visible: statistics.available && statistics.value("enabled", statistics.revision) === true
            title: qsTr("Refresh of the measured values")
            description: qsTr("How often the power assistant reads the statistics of the daemon while the application runs.")
            choices: [
                { text: qsTr("1 s"), value: 1000 },
                { text: qsTr("2 s"), value: 2000 },
                { text: qsTr("5 s (default)"), value: 5000 },
                { text: qsTr("10 s"), value: 10000 },
                { text: qsTr("30 s"), value: 30000 }
            ]
            value: advisor.statisticsRefreshMs
            onSelected: value => advisor.statisticsRefreshMs = value
        }

        RowLayout {
            Layout.fillWidth: true
            visible: statistics.available && statistics.value("enabled", statistics.revision) === true
            spacing: 12

            Label {
                Layout.fillWidth: true
                text: qsTr("Collected %1 s of the last 10 minutes.").arg(Math.round(statistics.value("sample_count", statistics.revision) * (statistics.value("sample_interval_ms", statistics.revision) || 1000) / 1000))
                color: theme.subtext
                wrapMode: Text.Wrap
            }

            ThemedButton {
                text: qsTr("Reset Statistics")
                onClicked: {
                    statistics.applyValues({ "reset": "all" })
                    notifications.notify(qsTr("Power Assistant"), qsTr("The collected statistics were reset"), "success")
                }
            }
        }

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Label {
                Layout.fillWidth: true
                text: advisor.ignoredCount > 0 ? qsTr("%1 ignored findings are not shown.").arg(advisor.ignoredCount)
                                               : qsTr("No ignored findings.")
                color: theme.subtext
                wrapMode: Text.Wrap
            }

            ThemedButton {
                text: qsTr("Show Ignored Again")
                enabled: advisor.ignoredCount > 0
                onClicked: advisor.restoreIgnored()
            }
        }
    }

    Section {
        Layout.fillWidth: true
        Layout.columnSpan: page.columns
        title: qsTr("Reset")

        RowLayout {
            Layout.fillWidth: true
            spacing: 12

            Label {
                Layout.fillWidth: true
                text: qsTr("Reset the settings of the application (theme, language, tray, logging), of the power assistant and of the daemon to their defaults. Hardware settings and saved profiles are not changed.")
                color: theme.subtext
                wrapMode: Text.Wrap
            }

            ThemedButton {
                text: qsTr("Reset to Defaults")
                onClicked: confirm.ask(qsTr("Reset to Defaults"), qsTr("Reset the settings of the application, of the power assistant and of the daemon to their default values?"),
                                       qsTr("Reset"), true, () => {
                    appSettings.resetToDefaults()
                    advisor.resetToDefaults()

                    // The daemon only while connected (the page opens also without it)
                    if (daemon.available)
                        page.sendDaemon({ "apply_settings_on_start": true, "save_settings_on_exit": true,
                                          "debug_logging": false, "trace_logging": false })

                    notifications.notify(qsTr("Settings"), daemon.available ? qsTr("Settings reset to defaults")
                                                                            : qsTr("Settings of the application reset to defaults\nThe daemon is not connected, its settings were not reset."),
                                         daemon.available ? "success" : "warning")
                })
            }
        }
    }

    ConfirmDialog {
        id: confirm
    }

    // Bottom right over the page
    Notifications {
        id: notifications

        parent: page
        z: 100
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.rightMargin: 24
        anchors.bottomMargin: 24
        width: 380
        height: parent.height / 2
    }
}
