// SPDX-License-Identifier: GPL-2.0
// Modern Fluent Dark Shell inspired by Lenovo Legion Toolkit:
//  - Left vertical NavigationView sidebar (Dashboard, Power & Thermal, CPU Tuning, GPU & Device, Profiles, Keyboard;
//    footer: Settings, Information, Help, Exit),
//  - Persistent daemon-connected workspace (instant page switching, live sensor buffers preserved, all advisorId pages
//    kept alive for Power Assistant navigation & quick fixes; cleanly torn down and rebuilt on daemon reconnect),
//  - Power Assistant banner and compact bottom status bar.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

Control {
    id: shell

    padding: 0

    background: Rectangle {
        color: theme.window
    }

    readonly property var pages: [
        { id: "dashboard",   name: qsTr("Dashboard"),       icon: "home",        daemon: true,  footer: false },
        { id: "power",       name: qsTr("Power & Thermal"), icon: "limits",      daemon: true,  footer: false },
        { id: "cpu",         name: qsTr("CPU Tuning"),      icon: "cpu",         daemon: true,  footer: false },
        { id: "device",      name: qsTr("GPU & Device"),    icon: "gpu",         daemon: true,  footer: false },
        { id: "profiles",    name: qsTr("Profiles"),        icon: "profiles",    daemon: true,  footer: false },
        { id: "keyboard",    name: qsTr("Keyboard"),        icon: "keyboard",    daemon: true,  footer: false },
        { id: "settings",    name: qsTr("Settings"),        icon: "settings",    daemon: false, footer: true  },
        { id: "information", name: qsTr("Information"),     icon: "information", daemon: true,  footer: true  },
        { id: "help",        name: qsTr("Help"),            icon: "help",        daemon: false, footer: true  }
    ]

    property string currentPageId: "dashboard"
    property int    powerTabIndex: 0
    property int    cpuTabIndex: 0
    property int    deviceTabIndex: 0

    readonly property var  current: {
        for (const page of pages)
            if (page.id === currentPageId)
                return page
        return pages[0]
    }
    readonly property bool isStandalone: current.id === "settings" || current.id === "help"
    readonly property bool pageShown: !current.daemon || appState.connected

    function navigateTo(sectionId, tabIndex) {
        if (sectionId === "power" && tabIndex !== undefined)
            powerTabIndex = tabIndex
        else if (sectionId === "cpu" && tabIndex !== undefined)
            cpuTabIndex = tabIndex
        else if (sectionId === "device" && tabIndex !== undefined)
            deviceTabIndex = tabIndex

        currentPageId = sectionId
    }

    palette.window:          theme.window
    palette.windowText:      theme.text
    palette.text:            theme.text
    palette.base:            theme.base
    palette.button:          theme.base
    palette.buttonText:      theme.text
    palette.highlight:       theme.accent
    palette.highlightedText: theme.accentText
    font.pixelSize:          theme.fontPixelSize

    Connections {
        target: appState

        function onAboutRequested() {
            about.open()
        }

        function onDaemonNotification(notification) {
            if (notification.action === "POWER_ADAPTER_LOW_WATTAGE") {
                hardwareNotifications.notify(qsTr("Power adapter"), qsTr("Low wattage power adapter connected\nThe performance of the notebook is limited."),
                                             "warning", "power-adapter")
                return
            }

            if (notification.action === "PROFILE_LOADED_AUTOMATICALLY") {
                hardwareNotifications.notify(qsTr("Profiles"), qsTr("Profile '%1' loaded automatically\n%2.").arg(notification.profile).arg(shell.capitalized(notification.reason)),
                                             "info", "automation")
                return
            }

            if (notification.action !== "SPECIAL_KEY_PRESSED")
                return

            if (notification.special_key === "CAMERAON")
                hardwareNotifications.notify(qsTr("Camera"), qsTr("Camera shutter is open"), "info", "camera-shutter")
            else if (notification.special_key === "CAMERAOFF")
                hardwareNotifications.notify(qsTr("Camera"), qsTr("Camera shutter is closed"), "info", "camera-shutter")
        }
    }

    // Power Assistant navigation to any sub-tab
    Connections {
        target: advisor

        function onNavigateRequested(target) {
            switch (target) {
            case "power":       shell.navigateTo("power", 0); break
            case "fan-curve":   shell.navigateTo("power", 1); break
            case "cpu-control": shell.navigateTo("cpu", 0); break
            case "cpu-freq":    shell.navigateTo("cpu", 1); break
            case "cpu-power":   shell.navigateTo("cpu", 2); break
            case "gpu":         shell.navigateTo("device", 0); break
            case "device":      shell.navigateTo("device", 1); break
            case "system":      shell.navigateTo("device", 2); break
            default:            shell.navigateTo("dashboard"); break
            }
        }
    }

    DataSource {
        id: keyboardState

        dataType: "RGB_CONTROLLER"
        request: ({ "request_flags": 0x020 })
    }

    DataSource {
        id: keyboard4Zone

        dataType: "KEYBOARD_FOUR_ZONE"
    }

    VersionCheck {
        id: versionCheck
    }

    readonly property bool   perKeyKeyboard: keyboardState.available && keyboardState.value("britness.max", keyboardState.revision) > 0
    readonly property string keyboardUrl: !perKeyKeyboard && keyboard4Zone.available ? "qrc:/ui/Keyboard4ZonePage.qml" : "qrc:/ui/KeyboardPage.qml"

    function capitalized(text) {
        const value = String(text ?? "")
        return value.length > 0 ? value.charAt(0).toUpperCase() + value.slice(1) : value
    }

    function pageAvailable(id) {
        if (id !== "keyboard" || !appState.connected)
            return true

        return shell.perKeyKeyboard || keyboard4Zone.available
    }

    function pageReason(id) {
        if (id !== "keyboard")
            return ""

        if (keyboardState.moduleError.length > 0)
            return keyboardState.moduleError

        return keyboardState.available ? qsTr("No supported RGB keyboard (per-key USB 048d:c1xx, c6xx, c9xx or 4-zone) was found") : keyboardState.lastError
    }

    // WinUI3 / LLT sidebar navigation item
    component NavItem: AbstractButton {
        id: navItem

        property string iconName
        property bool   current: false
        property bool   available: true
        property string reason
        readonly property bool grayed: !available && !current

        Layout.fillWidth: true
        implicitHeight: 38
        hoverEnabled: true

        background: Rectangle {
            radius: theme.inputRadius
            color: navItem.current ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, theme.dark ? 0.16 : 0.12)
                 : navItem.hovered ? theme.itemHoverBackground : "transparent"

            // WinUI3 vertical active indicator pill on left edge
            Rectangle {
                visible: navItem.current
                x: 2
                anchors.verticalCenter: parent.verticalCenter
                width: 3
                height: 18
                radius: 1.5
                color: theme.accent
            }
        }

        contentItem: RowLayout {
            spacing: 11

            Item { Layout.preferredWidth: 6 }

            TintedIcon {
                Layout.alignment: Qt.AlignVCenter
                Layout.preferredWidth: 17
                Layout.preferredHeight: 17
                source: "qrc:/ui/icons/" + navItem.iconName + ".svg"
                color: navItem.current ? theme.accent
                     : navItem.grayed ? theme.disabledText
                     : navItem.hovered ? theme.text : theme.subtext
            }

            Label {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignVCenter
                text: navItem.text
                font.bold: navItem.current
                color: navItem.current ? theme.text
                     : navItem.grayed ? theme.disabledText
                     : navItem.hovered ? theme.text : theme.subtext
                elide: Text.ElideRight
            }

            Item { Layout.preferredWidth: 4 }
        }

        ThemedToolTip {
            visible: navItem.hovered && !navItem.available && navItem.reason.length > 0
            delay: 450
            text: navItem.reason
        }
    }

    // Sub-tabbed workspace section (Power & Thermal, CPU Tuning, GPU & Device)
    component SubTabPage: Item {
        id: subPage

        property string sectionTitle
        property string sectionSubtitle: ""
        property int    tabIndex: 0
        default property alias tabContent: stack.data

        signal tabActivated(int index)

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 16
            anchors.bottomMargin: 8
            spacing: 12

            RowLayout {
                Layout.fillWidth: true
                spacing: 16

                ColumnLayout {
                    spacing: 2

                    Label {
                        text: subPage.sectionTitle
                        font.pixelSize: theme.fontPixelSize + 8
                        font.bold: true
                        color: theme.text
                    }

                    Label {
                        visible: subPage.sectionSubtitle.length > 0
                        text: subPage.sectionSubtitle
                        font.pixelSize: theme.fontPixelSize - 1
                        color: theme.subtext
                    }
                }

                Item { Layout.fillWidth: true }

                ThemedTabBar {
                    id: subTabs

                    currentIndex: subPage.tabIndex
                    onCurrentIndexChanged: {
                        if (currentIndex !== subPage.tabIndex)
                            subPage.tabActivated(currentIndex)
                    }

                    Repeater {
                        model: stack.children

                        delegate: ThemedTabButton {
                            required property var modelData
                            required property int index

                            text: modelData.tabText
                            available: modelData.available
                            reason: modelData.reason
                            hint: modelData.description
                            iconSource: modelData.platform === "lenovo" ? "qrc:/images/icons/LenovoLegionIco.png" : ""
                            functionIcon: modelData.tabIcon !== undefined ? "qrc:/ui/icons/" + modelData.tabIcon + ".svg" : ""
                        }
                    }
                }
            }

            StackLayout {
                id: stack

                Layout.fillWidth: true
                Layout.fillHeight: true
                currentIndex: subPage.tabIndex
            }
        }
    }

    ColumnLayout {
        anchors.fill: parent
        spacing: 0

        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // Left Vertical Navigation Sidebar (LLT NavigationStore style)
            Rectangle {
                id: sidebar

                Layout.preferredWidth: 216
                Layout.fillHeight: true
                color: theme.sidebar

                ColumnLayout {
                    anchors.fill: parent
                    anchors.margins: 10
                    spacing: 4

                    // Brand Header (About)
                    AbstractButton {
                        id: brand

                        Layout.fillWidth: true
                        Layout.bottomMargin: 10
                        implicitHeight: 54
                        hoverEnabled: true
                        onClicked: about.open()

                        background: Rectangle {
                            radius: theme.radius
                            color: brand.hovered ? theme.itemHoverBackground : "transparent"
                        }

                        contentItem: RowLayout {
                            anchors.fill: parent
                            anchors.leftMargin: 8
                            anchors.rightMargin: 8
                            spacing: 10

                            LegionLogo {
                                Layout.alignment: Qt.AlignVCenter
                                Layout.preferredWidth: 32
                                Layout.preferredHeight: 32
                            }

                            ColumnLayout {
                                Layout.fillWidth: true
                                Layout.alignment: Qt.AlignVCenter
                                spacing: 0

                                Label {
                                    text: qsTr("Legion Toolkit")
                                    font.bold: true
                                    font.pixelSize: theme.fontPixelSize + 2
                                    color: theme.text
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }

                                Label {
                                    text: qsTr("Linux Edition")
                                    font.pixelSize: theme.fontPixelSize - 2
                                    color: theme.subtext
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                }
                            }
                        }

                        ThemedToolTip {
                            visible: brand.hovered
                            delay: 500
                            text: qsTr("About Lenovo Legion Linux Toolkit")
                        }
                    }

                    // Primary navigation entries
                    Repeater {
                        model: shell.pages.filter(p => !p.footer)

                        delegate: NavItem {
                            required property var modelData

                            text: modelData.name
                            iconName: modelData.icon
                            current: shell.currentPageId === modelData.id
                            available: shell.pageAvailable(modelData.id)
                            reason: shell.pageReason(modelData.id)
                            onClicked: shell.currentPageId = modelData.id
                        }
                    }

                    Item {
                        Layout.fillHeight: true
                    }

                    // Divider before footer navigation
                    Rectangle {
                        Layout.fillWidth: true
                        Layout.topMargin: 4
                        Layout.bottomMargin: 4
                        implicitHeight: 1
                        color: theme.groupBorder
                    }

                    // Footer navigation entries (Settings, Information, Help)
                    Repeater {
                        model: shell.pages.filter(p => p.footer)

                        delegate: NavItem {
                            required property var modelData

                            text: modelData.name
                            iconName: modelData.icon
                            current: shell.currentPageId === modelData.id
                            available: shell.pageAvailable(modelData.id)
                            reason: shell.pageReason(modelData.id)
                            onClicked: shell.currentPageId = modelData.id
                        }
                    }

                    NavItem {
                        text: qsTr("Quit")
                        iconName: "exit"
                        onClicked: appState.quit()
                    }
                }

                // Right hairline separator
                Rectangle {
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.right: parent.right
                    width: 1
                    color: theme.groupBorder
                }
            }

            // Right Content Area
            ColumnLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true
                spacing: 0

                Item {
                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    // Persistent daemon-connected workspace (recreated cleanly on reconnect)
                    Loader {
                        id: workspaceLoader

                        anchors.fill: parent
                        active: appState.connected
                        visible: appState.connected && !shell.isStandalone
                        sourceComponent: connectedWorkspaceComponent
                    }

                    // Standalone pages (Settings & Help — available even without daemon)
                    Loader {
                        id: standaloneLoader

                        anchors.fill: parent
                        active: shell.isStandalone
                        visible: shell.isStandalone
                        source: shell.currentPageId === "settings" ? "qrc:/ui/PreferencesPage.qml"
                              : shell.currentPageId === "help" ? "qrc:/ui/HelpPage.qml" : ""
                    }

                    // Disconnected card for daemon pages
                    Item {
                        anchors.fill: parent
                        visible: !shell.pageShown

                        UnavailableCard {
                            icon: "qrc:/ui/icons/plug.svg"
                            iconColor: theme.danger
                            title: qsTr("Not connected to the daemon")
                            text: qsTr("The page %1 needs LenovoLegion-Daemon. Check that the service runs (systemctl status lenovo-legion-daemon.service) and that your user is in the group legion.").arg(shell.current.name)

                            ThemedButton {
                                primary: true
                                text: qsTr("Reconnect")
                                onClicked: appState.reconnect()
                            }

                            ThemedButton {
                                text: qsTr("Open Help")
                                onClicked: shell.currentPageId = "help"
                            }
                        }
                    }

                    // Floating notifications overlay (errors & hardware events)
                    Notifications {
                        id: hardwareNotifications

                        z: 100
                        anchors.right: parent.right
                        anchors.bottom: parent.bottom
                        anchors.rightMargin: 20
                        anchors.bottomMargin: 64
                        width: 420
                        height: parent.height / 2
                    }
                }

                // Power Assistant strip (always accessible while connected)
                Item {
                    Layout.fillWidth: true
                    Layout.leftMargin: 16
                    Layout.rightMargin: 16
                    Layout.bottomMargin: 8
                    implicitHeight: advisorBanner.implicitHeight
                    visible: appState.connected && advisor.enabled

                    AdvisorBanner {
                        id: advisorBanner

                        anchors.fill: parent
                    }
                }
            }
        }

        // Compact Status Bar
        Rectangle {
            Layout.fillWidth: true
            implicitHeight: 32
            color: theme.sidebar

            Rectangle {
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.top: parent.top
                height: 1
                color: theme.groupBorder
            }

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 14
                anchors.rightMargin: 14
                spacing: 14

                Row {
                    Layout.alignment: Qt.AlignVCenter
                    spacing: 7

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 8
                        height: 8
                        radius: 4
                        color: appState.connected ? theme.success : theme.danger
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: appState.connected ? qsTr("Daemon connected") : qsTr("Daemon disconnected")
                        font.pixelSize: theme.fontPixelSize - 1
                        color: theme.subtext
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        visible: !appState.connected
                        text: qsTr("Reconnect")
                        font.bold: true
                        font.pixelSize: theme.fontPixelSize - 1
                        font.underline: reconnectHover.hovered
                        color: theme.accent

                        HoverHandler {
                            id: reconnectHover
                            cursorShape: Qt.PointingHandCursor
                        }

                        TapHandler {
                            onTapped: appState.reconnect()
                        }
                    }
                }

                Row {
                    Layout.alignment: Qt.AlignVCenter
                    visible: versionCheck.mismatch
                    spacing: 5

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: "⚠"
                        color: theme.warning
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: qsTr("Restart needed")
                        font.bold: true
                        font.pixelSize: theme.fontPixelSize - 1
                        color: theme.warning

                        HoverHandler { id: versionHover }

                        ThemedToolTip {
                            visible: versionHover.hovered
                            delay: 300
                            text: versionCheck.text
                        }
                    }
                }

                Row {
                    id: profileState

                    Layout.alignment: Qt.AlignVCenter
                    visible: appState.connected && powerProfile.available && active !== null
                    spacing: 7

                    DataSource {
                        id: powerProfile
                        dataType: "POWER_PROFILE"
                    }

                    readonly property FieldModel profile: powerProfile.field("current_value", powerProfile.revision)
                    readonly property var active: {
                        if (profile === null)
                            return null
                        for (const choice of profile.choices)
                            if (profile.value === choice.value)
                                return choice
                        return null
                    }

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 1
                        height: 14
                        color: theme.groupBorder
                    }

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 8
                        height: 8
                        radius: 4
                        color: profileState.active !== null && profileState.active.color !== undefined ? profileState.active.color : theme.accent
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: profileState.active !== null ? profileState.active.text : ""
                        font.bold: true
                        font.pixelSize: theme.fontPixelSize - 1
                        color: theme.text
                    }
                }

                Row {
                    id: activeProfile

                    readonly property string name: String(profiles.value("active", profiles.revision) ?? "")

                    Layout.alignment: Qt.AlignVCenter
                    visible: appState.connected && name.length > 0
                    spacing: 7

                    DataSource {
                        id: profiles
                        dataType: "PROFILES"
                    }

                    Rectangle {
                        anchors.verticalCenter: parent.verticalCenter
                        width: 1
                        height: 14
                        color: theme.groupBorder
                    }

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: qsTr("Profile: <b>%1</b>").arg(activeProfile.name.replace(/&/g, "&amp;").replace(/</g, "&lt;"))
                        textFormat: Text.StyledText
                        font.pixelSize: theme.fontPixelSize - 1
                        color: theme.subtext

                        HoverHandler { id: activeProfileHover }

                        ThemedToolTip {
                            visible: activeProfileHover.hovered
                            delay: 450
                            text: qsTr("Active profile\nThe saved profile loaded last; all its settings are still active.")
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                BatteryIndicator {
                    Layout.alignment: Qt.AlignVCenter
                    visible: appState.connected
                }

                Label {
                    Layout.alignment: Qt.AlignVCenter
                    text: "v" + appState.version
                    font.pixelSize: theme.fontPixelSize - 1
                    color: theme.disabledText
                }
            }
        }
    }

    // Connected workspace component (hosts Dashboard, Power & Thermal, CPU Tuning, GPU & Device, Profiles, Keyboard, Info)
    Component {
        id: connectedWorkspaceComponent

        Item {
            id: workspace

            readonly property bool isNotificationHost: true

            function notify(title, message) {
                hardwareNotifications.notify(title, message, "error")
            }

            property bool visitedProfiles: false
            property bool visitedKeyboard: false
            property bool visitedInfo:     false

            readonly property var indexMap: ({
                "dashboard":   0,
                "power":       1,
                "cpu":         2,
                "device":      3,
                "profiles":    4,
                "keyboard":    5,
                "information": 6
            })

            readonly property int activeIndex: indexMap[shell.currentPageId] !== undefined ? indexMap[shell.currentPageId] : 0

            onActiveIndexChanged: {
                if (activeIndex === 4) visitedProfiles = true
                if (activeIndex === 5) visitedKeyboard = true
                if (activeIndex === 6) visitedInfo     = true
            }

            StackLayout {
                anchors.fill: parent
                currentIndex: workspace.activeIndex

                // 0: Dashboard (LLT style)
                HomePage {
                    onNavigateRequested: (sectionId, tabIndex) => shell.navigateTo(sectionId, tabIndex)
                }

                // 1: Power & Thermal (Custom Mode Limits + Offsets + Fan Curve)
                SubTabPage {
                    sectionTitle: qsTr("Power & Thermal")
                    sectionSubtitle: qsTr("Custom mode CPU/GPU power limits, range offsets and fan curve")
                    tabIndex: shell.powerTabIndex
                    onTabActivated: idx => shell.powerTabIndex = idx

                    PowerPage    { title: ""; transparent: true; readonly property string tabText: qsTr("Power Limits"); readonly property string tabIcon: "limits"; readonly property string advisorId: "power" }
                    FanCurvePage { title: ""; transparent: true; readonly property string tabText: qsTr("Fan Curve");    readonly property string tabIcon: "fan";    readonly property string advisorId: "fan-curve" }
                }

                // 2: CPU Tuning (Cores/Governor/EPP + Frequency + P-State/Voltage)
                SubTabPage {
                    sectionTitle: qsTr("CPU Tuning")
                    sectionSubtitle: qsTr("Per-core & per-CCD governor, EPP, frequency caps and P-State controls")
                    tabIndex: shell.cpuTabIndex
                    onTabActivated: idx => shell.cpuTabIndex = idx

                    CpuControlPage   { title: ""; transparent: true; readonly property string tabText: qsTr("Cores, Governor & EPP"); readonly property string tabIcon: "cpu" }
                    CpuFrequencyPage { title: ""; transparent: true; readonly property string tabText: qsTr("Frequency Limits");      readonly property string tabIcon: "frequency" }
                    CpuPowerPage     { title: ""; transparent: true; readonly property string tabText: qsTr("P-State & Voltage");     readonly property string tabIcon: "power"; readonly property string advisorId: "cpu-power" }
                }

                // 3: GPU & Device
                SubTabPage {
                    sectionTitle: qsTr("GPU & Device")
                    sectionSubtitle: qsTr("Graphics mode, NVIDIA clocks, hardware toggles and PCIe power saving")
                    tabIndex: shell.deviceTabIndex
                    onTabActivated: idx => shell.deviceTabIndex = idx

                    GpuPage    { title: ""; transparent: true; readonly property string tabText: qsTr("GPU");    readonly property string tabIcon: "gpu";    readonly property string advisorId: "gpu" }
                    DevicePage { title: ""; transparent: true; readonly property string tabText: qsTr("Device"); readonly property string tabIcon: "device"; readonly property string advisorId: "device" }
                    SystemPage { title: ""; transparent: true; readonly property string tabText: qsTr("System"); readonly property string tabIcon: "plug";   readonly property string advisorId: "system" }
                }

                // 4: Profiles
                Loader {
                    active: workspace.visitedProfiles || workspace.activeIndex === 4
                    source: "qrc:/ui/ProfilesPage.qml"
                }

                // 5: Keyboard RGB
                Loader {
                    active: workspace.visitedKeyboard || workspace.activeIndex === 5
                    source: shell.keyboardUrl
                }

                // 6: System Information
                Loader {
                    active: workspace.visitedInfo || workspace.activeIndex === 6
                    source: "qrc:/ui/InformationPage.qml"
                }
            }
        }
    }

    AboutDialog {
        id: about
    }
}
