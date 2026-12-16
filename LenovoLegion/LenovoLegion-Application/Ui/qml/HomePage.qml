// SPDX-License-Identifier: GPL-2.0
// LLT-inspired Dashboard:
//  - Top live sensors telemetry strip (CPU/GPU/Temps/CCD1+CCD2/Fans with smooth gradient charts)
//  - Responsive 2-column control grid:
//      Left:  Power Mode selector cards + Saved Profiles quick switcher
//      Right: Quick Hardware & Charging toggles (Battery Conservation, Rapid Charge, USB Charging,
//             OverDrive, Fn Lock, Touchpad, Win Key, Camera, Lights) + Graphics/SMT quick status
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

ScrollView {
    id: home

    signal navigateRequested(string sectionId, int tabIndex)

    contentWidth: availableWidth
    clip: true

    background: Rectangle {
        color: theme.window
    }

    rightPadding: vbar.size < 1.0 ? vbar.width + 4 : 0

    ScrollBar.vertical: ThemedScrollBar {
        id: vbar

        parent: home
        x: home.width - width
        y: 0
        height: home.availableHeight
    }

    DataSource {
        id: other
        dataType: "OTHER"
        autoApply: true
    }

    DataSource {
        id: gpuSwitch
        dataType: "OTHER_GPU_SWITCH"
    }

    DataSource {
        id: smt
        dataType: "CPU_SMT"
    }

    readonly property bool wideLayout: availableWidth >= 880

    readonly property bool hasChargingControls:
        other.available && (
            other.value("conservation_mode.supported", other.revision) === true
            || other.value("rapid_charge.supported", other.revision) === true
            || other.value("usb_charging.supported", other.revision) === true
        )

    readonly property bool hasHardwareControls:
        other.available && (
            other.value("over_drive.supported", other.revision) === true
            || other.value("fn_lock.supported", other.revision) === true
            || other.value("touch_pad.supported", other.revision) === true
            || other.value("win_key.supported", other.revision) === true
            || other.value("camera_power.supported", other.revision) === true
            || other.value("logo_light.supported", other.revision) === true
            || other.value("ports_light.supported", other.revision) === true
        )

    readonly property string gpuModeText: {
        if (!gpuSwitch.available || gpuSwitch.value("supported", gpuSwitch.revision) !== true)
            return ""
        const m = gpuSwitch.value("current", gpuSwitch.revision)
        switch (m) {
        case 0: return qsTr("Hybrid (Default)")
        case 1: return qsTr("iGPU Only")
        case 2: return qsTr("Hybrid (Auto)")
        case 3: return qsTr("dGPU Only (G-Sync)")
        case 4: return qsTr("Integrated (BIOS)")
        default: return qsTr("Unknown")
        }
    }

    // Compact quick toggle row (LLT Dashboard card row style)
    component QuickToggleTile: Rectangle {
        id: tile

        property DataSource source
        property string     path
        property string     labelOverride: ""

        readonly property FieldModel model: source !== null ? source.field(path, source.revision) : null

        visible: model !== null && model.visible
        Layout.fillWidth: true
        implicitHeight: 44
        radius: theme.inputRadius
        color: tileHover.hovered ? theme.cardHover : theme.base
        border.width: 1
        border.color: (model !== null && model.value === true) ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.45) : theme.groupBorder

        HoverHandler { id: tileHover }

        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            enabled: tile.model !== null && !tile.model.readonly && tile.model.enabled
            onClicked: if (tile.model !== null) tile.model.value = !tile.model.value
        }

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            spacing: 10

            Label {
                Layout.fillWidth: true
                text: tile.labelOverride.length > 0 ? tile.labelOverride : (tile.model !== null ? tile.model.label : "")
                color: theme.text
                font.pixelSize: theme.fontPixelSize
                elide: Text.ElideRight
            }

            ThemedSwitch {
                enabled: tile.model !== null && !tile.model.readonly && tile.model.enabled
                checked: tile.model !== null && tile.model.value === true
                onToggled: if (tile.model !== null) tile.model.value = checked
            }
        }

        ThemedToolTip {
            visible: tileHover.hovered && text.length > 0
            delay: 450
            text: tile.model !== null ? tile.model.tooltip : ""
        }
    }

    ColumnLayout {
        width: home.availableWidth
        spacing: 14

        // Top Dashboard header bar
        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            Layout.topMargin: 16
            spacing: 10

            ColumnLayout {
                Layout.fillWidth: true
                spacing: 2

                Label {
                    text: qsTr("Dashboard")
                    font.pixelSize: theme.fontPixelSize + 9
                    font.bold: true
                    color: theme.text
                }

                Label {
                    text: qsTr("Live hardware telemetry, power modes and quick laptop controls")
                    font.pixelSize: theme.fontPixelSize - 1
                    color: theme.subtext
                }
            }

            ThemedButton {
                text: qsTr("Power & Thermal →")
                onClicked: home.navigateRequested("power", 0)
            }

            ThemedButton {
                text: qsTr("CPU Tuning →")
                onClicked: home.navigateRequested("cpu", 0)
            }
        }

        // Live Sensors Telemetry Strip
        HwMonitorPage {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            Layout.preferredHeight: contentHeight + topPadding + bottomPadding
            title: ""
            transparent: true
            changeBar: false
        }

        // LLT-style 2-column responsive Dashboard Grid
        GridLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 16
            Layout.rightMargin: 16
            Layout.bottomMargin: 16
            columns: home.wideLayout ? 2 : 1
            columnSpacing: 14
            rowSpacing: 14

            // Left column: Power Mode + Saved Profiles
            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.alignment: Qt.AlignTop
                spacing: 14

                PowerProfilesPanel {
                    Layout.fillWidth: true
                    onConfigureCustomRequested: home.navigateRequested("power", 0)
                }

                SavedProfilesPanel {
                    Layout.fillWidth: true
                }
            }

            // Right column: Quick Controls (Charging, Hardware, GPU/CPU shortcuts)
            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.alignment: Qt.AlignTop
                spacing: 14

                Section {
                    Layout.fillWidth: true
                    title: qsTr("Battery & Charging")
                    visible: home.hasChargingControls

                    QuickToggleTile { source: other; path: "conservation_mode.current" }
                    QuickToggleTile { source: other; path: "rapid_charge.current" }
                    QuickToggleTile { source: other; path: "usb_charging.current" }
                }

                Section {
                    Layout.fillWidth: true
                    title: qsTr("Quick Hardware Controls")
                    visible: home.hasHardwareControls

                    GridLayout {
                        Layout.fillWidth: true
                        columns: home.wideLayout ? 2 : 1
                        columnSpacing: 8
                        rowSpacing: 8

                        QuickToggleTile { source: other; path: "over_drive.current" }
                        QuickToggleTile { source: other; path: "fn_lock.current" }
                        QuickToggleTile { source: other; path: "touch_pad.current" }
                        QuickToggleTile { source: other; path: "win_key.current" }
                        QuickToggleTile { source: other; path: "camera_power.current" }
                        QuickToggleTile { source: other; path: "logo_light.current" }
                        QuickToggleTile { source: other; path: "ports_light.current" }
                    }
                }

                Section {
                    Layout.fillWidth: true
                    title: qsTr("Graphics & Processor")

                    RowLayout {
                        Layout.fillWidth: true
                        visible: home.gpuModeText.length > 0
                        spacing: 10

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Label {
                                text: qsTr("GPU Working Mode")
                                font.bold: true
                                color: theme.text
                            }

                            Label {
                                text: home.gpuModeText + (gpuSwitch.value("restart_required", gpuSwitch.revision) === true ? qsTr(" · Restart pending") : "")
                                color: gpuSwitch.value("restart_required", gpuSwitch.revision) === true ? theme.warning : theme.subtext
                                font.pixelSize: theme.fontPixelSize - 1
                            }
                        }

                        ThemedButton {
                            text: qsTr("Configure")
                            onClicked: home.navigateRequested("device", 1)
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 1
                        visible: home.gpuModeText.length > 0 && smt.available && smt.count("settable_controls", smt.revision) > 0
                        color: theme.groupBorder
                        opacity: 0.7
                    }

                    RowLayout {
                        Layout.fillWidth: true
                        visible: smt.available && smt.count("settable_controls", smt.revision) > 0
                        spacing: 10

                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 2

                            Label {
                                text: qsTr("SMT (Hyper-Threading)")
                                font.bold: true
                                color: theme.text
                            }

                            Label {
                                text: smt.value("active", smt.revision) !== false ? qsTr("All logical threads active") : qsTr("Sibling threads disabled")
                                color: theme.subtext
                                font.pixelSize: theme.fontPixelSize - 1
                            }
                        }

                        ThemedSwitch {
                            checked: smt.value("active", smt.revision) !== false
                            onToggled: {
                                smt.applyValues({ "control": checked ? "on" : "off" })
                                checked = Qt.binding(() => smt.value("active", smt.revision) !== false)
                            }
                        }
                    }

                    Rectangle {
                        Layout.fillWidth: true
                        implicitHeight: 1
                        color: theme.groupBorder
                        opacity: 0.7
                    }

                    Flow {
                        Layout.fillWidth: true
                        spacing: 8

                        ThemedButton {
                            text: qsTr("Cores & EPP")
                            onClicked: home.navigateRequested("cpu", 0)
                        }

                        ThemedButton {
                            text: qsTr("Freq Limits")
                            onClicked: home.navigateRequested("cpu", 1)
                        }

                        ThemedButton {
                            text: qsTr("Fan Curve")
                            onClicked: home.navigateRequested("power", 1)
                        }

                        ThemedButton {
                            text: qsTr("GPU Clocks")
                            onClicked: home.navigateRequested("device", 0)
                        }
                    }
                }
            }
        }
    }
}
