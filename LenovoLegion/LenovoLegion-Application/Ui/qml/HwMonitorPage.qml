// SPDX-License-Identifier: GPL-2.0
// Modern LLT-style live telemetry monitor strip:
//  - Compact top action bar (Live Sensors title, CPU Details / GPU Details buttons, Time Window selector),
//  - Smooth antialiased gradient charts for CPU Avg/P/E Freq, CPU Power, GPU Power, iGPU Load,
//    Legion EC Temperatures, AMD Dual-CCD Die Temperatures (Tccd1 / Tccd2), and Fans.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

SettingsPage {
    id: page

    title: qsTr("HW Monitoring")

    readonly property int refreshInterval: 500

    DataSource {
        id: hw

        dataType: "HW_MONITORING"
        interval: page.refreshInterval
    }

    DataSource {
        id: nvml

        dataType: "NVIDIA_NWML"
        interval: page.refreshInterval
    }

    DataSource {
        id: igpu

        dataType: "IGPU_FREQUENCY"
        interval: page.refreshInterval
    }

    readonly property bool igpuShown: igpu.available
    readonly property bool dgpuShown: nvml.available

    onDgpuShownChanged: if (!dgpuShown) gpuWindow.open = false

    property real previousIdle: -1
    property real previousIdleTime: 0
    property real igpuBusy: 0
    property int  igpuRevision: -1

    function igpuLoad() {
        if (igpu.present("busy_percent", igpu.revision))
            return igpu.value("busy_percent", igpu.revision)

        if (!igpu.present("idle_residency_ms", igpu.revision))
            return 0

        const idle = Number(igpu.value("idle_residency_ms", igpu.revision))
        const now  = igpu.present("idle_read_at_ms", igpu.revision) ? Number(igpu.value("idle_read_at_ms", igpu.revision)) : igpu.receivedAt

        if (igpu.revision === igpuRevision)
            return igpuBusy

        igpuRevision = igpu.revision

        if (previousIdle >= 0 && idle >= previousIdle && now > previousIdleTime)
            igpuBusy = Math.max(0, Math.min(100, 100 - 100 * (idle - previousIdle) / (now - previousIdleTime)))

        previousIdle = idle
        previousIdleTime = now

        return igpuBusy
    }

    DataSource {
        id: topology

        dataType: "CPU_TOPOLOGY"
    }

    DataSource {
        id: cpuInfo

        dataType: "CPU_INFO"
    }

    function ranges(field) {
        const cpus = []

        for (let range = 0; range < topology.count(field, topology.revision); ++range) {
            const min = topology.value(field + "[" + range + "].cpu_min", topology.revision)
            const max = topology.value(field + "[" + range + "].cpu_max", topology.revision)

            for (let cpu = min; cpu <= max; ++cpu)
                cpus.push(cpu)
        }

        return cpus
    }

    readonly property var  performance: (topology.count("active_cpus_core", topology.revision) > 0 ? ranges("active_cpus_core") : ranges("active_cpus"))
    readonly property var  efficient:   (ranges("active_cpus_atom"))
    readonly property bool hybrid:      efficient.length > 0

    function frequencyRange(cpus) {
        const range = { min: Number.MAX_VALUE, max: 0, scaleMin: Number.MAX_VALUE, scaleMax: 0 }

        for (const cpu of cpus) {
            const prefix = "cpux_freq[" + cpu + "]."
            range.min      = Math.min(range.min,      hw.value(prefix + "cpu_info_min_freq", hw.revision) / 1000)
            range.max      = Math.max(range.max,      hw.value(prefix + "cpu_info_max_freq", hw.revision) / 1000)
            range.scaleMin = Math.min(range.scaleMin, hw.value(prefix + "cpu_scaling_min_freq", hw.revision) / 1000)
            range.scaleMax = Math.max(range.scaleMax, hw.value(prefix + "cpu_scaling_max_freq", hw.revision) / 1000)
        }

        return cpus.length > 0 ? range : { min: 0, max: 0, scaleMin: 0, scaleMax: 0 }
    }

    function averageFrequency(cpus) {
        let sum = 0

        for (const cpu of cpus)
            sum += hw.value("cpux_freq[" + cpu + "].cpu_scaling_cur_freq", hw.revision)

        return cpus.length > 0 ? Math.floor(sum / cpus.length / 1000) : 0
    }

    function frequencyText(name, value, range) {
        return name + " Average Frequency: " + value + " MHz\n"
             + name + " Min Frequency: " + range.min + " MHz\n"
             + name + " Max Frequency: " + range.max + " MHz\n"
             + name + " Scale Min Frequency: " + range.scaleMin + " MHz\n"
             + name + " Scale Max Frequency: " + range.scaleMax + " MHz"
    }

    readonly property var performanceRange: (frequencyRange(performance))
    readonly property var efficientRange:   (frequencyRange(efficient))
    readonly property var allRange:         efficient.length > 0
        ? { min: Math.min(performanceRange.min, efficientRange.min), max: Math.max(performanceRange.max, efficientRange.max),
            scaleMin: Math.min(performanceRange.scaleMin, efficientRange.scaleMin), scaleMax: Math.max(performanceRange.scaleMax, efficientRange.scaleMax) }
        : performanceRange

    property real previousEnergy: -1
    property real previousTime: 0
    property real cpuPower: 0

    function sample() {
        const energy = Number(hw.value("intel_power.power_cap_cpu_energy", hw.revision))
        const now = hw.present("intel_power.energy_read_at_ms", hw.revision) ? Number(hw.value("intel_power.energy_read_at_ms", hw.revision)) : hw.receivedAt
        const elapsed = (now - previousTime) * 1000

        if (previousEnergy >= 0 && energy >= previousEnergy && elapsed > 0)
            cpuPower = Math.floor((energy - previousEnergy) / elapsed)

        previousEnergy = energy
        previousTime = now

        cpuAverage.push(averageFrequency(performance.concat(efficient)))
        pAverage.push(averageFrequency(performance))
        eAverage.push(averageFrequency(efficient))
        cpuPowerChart.push(cpuPower)
        gpuPowerChart.push(nvml.value("gpu_suspended", nvml.revision) ? 0 : nvml.value("hardware_monitor.power.value", nvml.revision) / 1000)

        if (page.igpuShown)
            igpuChart.push(page.igpuLoad())

        for (let i = 0; i < temps.count; ++i)
            temps.itemAt(i).push(hw.value("legion.temps[" + i + "].temp_value", hw.revision) / 1000)

        for (let i = 0; i < ccdTemps.count; ++i)
            ccdTemps.itemAt(i).push(hw.value("cpu_die_temps[" + i + "].temp_value", hw.revision) / 1000)

        for (let i = 0; i < fans.count; ++i)
            fans.itemAt(i).push(hw.value("legion.fans[" + i + "].fan_speed", hw.revision))

        if (cpuWindow.open)
            cpuWindow.sample()
    }

    Connections {
        target: hw

        function onMessageChanged() {
            page.sample()

            if (!page.historySeeded)
                Qt.callLater(page.seedHistory)
        }
    }

    Connections {
        target: nvml

        function onMessageChanged() {
            if (gpuWindow.open)
                gpuWindow.sample()
        }
    }

    CpuFrequencyWindow {
        id: cpuWindow

        hwSource: hw
        infoSource: cpuInfo
        topologySource: topology
        performance: page.performance
        efficient: page.efficient
        range: page.allRange
        cpuPower: page.cpuPower
    }

    GpuDetailsWindow {
        id: gpuWindow

        nvmlSource: nvml
    }

    DataSource {
        id: hwHistory

        dataType: "HW_MONITORING"
        request: ({ "history": true })
    }

    property bool historySeeded: false

    function seedHistory() {
        const count = hwHistory.count("history.series", hwHistory.revision)

        if (historySeeded || !hwHistory.available || count === 0)
            return

        const charts = { "cpu_power": cpuPowerChart, "cpu_freq": cpuAverage, "cpu_freq_p": pAverage, "cpu_freq_e": eAverage,
                         "igpu_load": igpuChart }
        const found  = []

        for (let i = 0; i < count; ++i) {
            const name = String(hwHistory.value("history.series[" + i + "].name", hwHistory.revision))
            let chart = charts[name] ?? null

            if (chart === null && name.startsWith("temp")) {
                const idx = Number(name.slice(4))
                if (idx >= hw.count("legion.temps", hw.revision))
                    continue
                chart = temps.itemAt(idx)
            } else if (chart === null && name.startsWith("ccd_temp")) {
                const idx = Number(name.slice(8))
                if (idx >= hw.count("cpu_die_temps", hw.revision))
                    continue
                chart = ccdTemps.itemAt(idx)
            } else if (chart === null && name.startsWith("fan")) {
                const idx = Number(name.slice(3))
                if (idx >= hw.count("legion.fans", hw.revision))
                    continue
                chart = fans.itemAt(idx)
            } else if (chart === null) {
                continue
            }

            if (chart === null || chart === undefined)
                return

            found.push({ chart: chart, values: hwHistory.repeatedValues("history.series[" + i + "].values", hwHistory.revision) })
        }

        for (const item of found)
            item.chart.seed(item.values)

        historySeeded = true
    }

    Connections {
        target: hwHistory
        function onMessageChanged() { Qt.callLater(page.seedHistory) }
    }

    DataSource {
        id: nvmlHistory

        dataType: "NVIDIA_NWML"
        request: ({ "power_history": true })
    }

    property bool gpuHistorySeeded: false

    function seedGpuHistory() {
        const values = nvmlHistory.repeatedValues("power_history", nvmlHistory.revision)

        if (gpuHistorySeeded || !nvmlHistory.available || values.length === 0)
            return

        gpuPowerChart.seed(values)
        gpuHistorySeeded = true
    }

    Connections {
        target: nvmlHistory
        function onMessageChanged() { Qt.callLater(page.seedGpuHistory) }
    }

    Component.onCompleted: {
        Qt.callLater(page.seedHistory)
        Qt.callLater(page.seedGpuHistory)
    }

    property int historyWindow: 0
    readonly property int historyMinutes: Number(hw.value("history_minutes", hw.revision) ?? 10)

    onHistoryMinutesChanged: if (historyWindow > historyMinutes * 60) historyWindow = historyMinutes * 60

    // Fluent card wrapper around live telemetry
    Section {
        Layout.fillWidth: true
        title: ""

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 10

            // Top bar: Live Sensors label, CCD delta chip (when dual-CCD), Details launchers, Time window selector
            RowLayout {
                Layout.fillWidth: true
                spacing: 8

                Label {
                    text: qsTr("Live Telemetry")
                    font.bold: true
                    font.pixelSize: theme.fontPixelSize + 1
                    color: theme.text
                }

                // Dual-CCD quick delta pill (e.g. "CCD1 48°C · CCD2 51°C")
                Rectangle {
                    visible: hw.count("cpu_die_temps", hw.revision) >= 2
                    implicitHeight: 24
                    implicitWidth: ccdSummaryRow.implicitWidth + 16
                    radius: 12
                    color: Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.12)
                    border.width: 1
                    border.color: Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.35)

                    Row {
                        id: ccdSummaryRow
                        anchors.centerIn: parent
                        spacing: 8

                        Repeater {
                            model: hw.count("cpu_die_temps", hw.revision)

                            delegate: Label {
                                required property int index
                                readonly property string lbl: String(hw.value("cpu_die_temps[" + index + "].temp_label", hw.revision) ?? "")
                                readonly property int    val: Math.round(Number(hw.value("cpu_die_temps[" + index + "].temp_value", hw.revision) ?? 0) / 1000)

                                text: lbl + " " + val + "°C"
                                font.pixelSize: theme.fontPixelSize - 2
                                font.bold: true
                                color: val >= 90 ? theme.danger : val >= 75 ? theme.warning : (index === 0 ? "#4cc2ff" : "#f59e0b")
                            }
                        }
                    }
                }

                Item { Layout.fillWidth: true }

                ThemedButton {
                    text: qsTr("CPU Details ↗")
                    checked: cpuWindow.open
                    onClicked: cpuWindow.open = !cpuWindow.open
                }

                ThemedButton {
                    visible: page.dgpuShown
                    text: qsTr("GPU Details ↗")
                    checked: gpuWindow.open
                    onClicked: gpuWindow.open = !gpuWindow.open
                }

                ThemedComboBox {
                    id: windowCombo

                    readonly property var windows: page.historyMinutes >= 30 ? [0, 600, 1800] : [0, 600]

                    implicitWidth: 132
                    model: page.historyMinutes >= 30 ? [qsTr("1 min (live)"), qsTr("10 min"), qsTr("30 min")] : [qsTr("1 min (live)"), qsTr("10 min")]
                    currentIndex: windows.indexOf(page.historyWindow)
                    onModelChanged: currentIndex = Qt.binding(() => windowCombo.windows.indexOf(page.historyWindow))
                    onActivated: index => page.historyWindow = windows[index]

                    ThemedToolTip {
                        visible: parent.hovered
                        delay: 450
                        text: qsTr("Time window of the telemetry charts (1 min live samples, or 10 / 30 min peak-preserving daemon history).")
                    }
                }
            }

            // Responsive telemetry chart grid
            GridLayout {
                id: telemetryGrid

                Layout.fillWidth: true
                columns: Math.max(2, Math.min(6, Math.floor((width + columnSpacing) / (175 + columnSpacing))))
                columnSpacing: 8
                rowSpacing: 8

                HistoryChart {
                    id: cpuAverage
                    windowSeconds: page.historyWindow
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#4cc2ff"
                    title: qsTr("CPU Clock") + " [%1 MHz]"
                    fieldWidth: 4
                    minimum: page.allRange.min
                    maximum: page.allRange.max
                    tooltip: page.frequencyText("CPU", Math.round(value), page.allRange)
                }

                HistoryChart {
                    id: pAverage
                    windowSeconds: page.historyWindow
                    visible: page.hybrid
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#38bdf8"
                    title: qsTr("P-Core") + " [%1 MHz]"
                    fieldWidth: 4
                    minimum: page.performanceRange.min
                    maximum: page.performanceRange.max
                    tooltip: page.frequencyText("P-Core", Math.round(value), page.performanceRange)
                }

                HistoryChart {
                    id: eAverage
                    windowSeconds: page.historyWindow
                    visible: page.hybrid
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#818cf8"
                    title: qsTr("E-Core") + " [%1 MHz]"
                    fieldWidth: 4
                    minimum: page.efficientRange.min
                    maximum: page.efficientRange.max
                    tooltip: page.frequencyText("E-Core", Math.round(value), page.efficientRange)
                }

                HistoryChart {
                    id: cpuPowerChart
                    windowSeconds: page.historyWindow
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#a855f7"
                    title: qsTr("CPU Power") + " [%1 W]"
                    minimum: 0
                    maximum: 250
                    tooltip: (cpuInfo.value("cpu_model", cpuInfo.revision)) + "\nPower: " + Math.round(value) + " W\nRange: 0 – 250 W"
                }

                HistoryChart {
                    id: gpuPowerChart
                    windowSeconds: page.historyWindow
                    visible: page.dgpuShown
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#3fb950"
                    title: qsTr("GPU Power") + " [%1 W]"
                    minimum: 0
                    maximum: Math.max(10, nvml.value("hardware_monitor.power.max_value", nvml.revision) / 1000)
                    tooltip: (nvml.value("gpu_suspended", nvml.revision)) ? nvml.value("name", nvml.revision) + "\nGPU is suspended (power saving)"
                           : nvml.value("name", nvml.revision) + "\nPower: " + Math.round(value) + " W\nRange: "
                             + Math.round(nvml.value("hardware_monitor.power.min_value", nvml.revision) / 1000)
                             + " – " + Math.round(nvml.value("hardware_monitor.power.max_value", nvml.revision) / 1000) + " W"
                }

                HistoryChart {
                    id: igpuChart
                    windowSeconds: page.historyWindow
                    visible: page.igpuShown
                    Layout.fillWidth: true
                    twoLines: true
                    seriesColor: "#2dd4bf"
                    title: qsTr("iGPU Load") + " [%1 %]"
                    minimum: 0
                    maximum: 100
                    tooltip: "Integrated GPU (" + (igpu.value("driver", igpu.revision) ?? "") + ")\nLoad: " + Math.round(value) + " %"
                             + "\nFrequency: " + (igpu.value("current_freq", igpu.revision) ?? 0) + " MHz"
                             + "\nLimits: " + (igpu.value("min_freq", igpu.revision) ?? 0) + " – " + (igpu.value("max_freq", igpu.revision) ?? 0) + " MHz"
                }

                // Legion EC Temperatures (CPU, GPU, SYS)
                Repeater {
                    id: temps

                    model: (hw.count("legion.temps", hw.revision))

                    delegate: HistoryChart {
                        required property int index

                        windowSeconds: page.historyWindow
                        readonly property string label: String(hw.value("legion.temps[" + index + "].temp_label", hw.revision) ?? "")

                        Layout.fillWidth: true
                        twoLines: true
                        seriesColor: label.toUpperCase().indexOf("GPU") >= 0 ? "#3fb950" : "#38bdf8"
                        title: label.replace(" Temperature", " Temp") + " [%1 °C]"
                        minimum: 30
                        maximum: 110
                        warning: 75
                        critical: 90
                        tooltip: label + ": " + Math.round(value) + " °C\nWarning: 75 °C · Critical: 90 °C"
                    }
                }

                // AMD Ryzen per-CCD die temperatures (Tccd1, Tccd2, ...)
                Repeater {
                    id: ccdTemps

                    model: (hw.count("cpu_die_temps", hw.revision))

                    delegate: HistoryChart {
                        required property int index

                        windowSeconds: page.historyWindow
                        readonly property string label: String(hw.value("cpu_die_temps[" + index + "].temp_label", hw.revision) ?? "")

                        Layout.fillWidth: true
                        twoLines: true
                        seriesColor: index === 0 ? "#4cc2ff" : "#f97316"
                        title: label + " [%1 °C]"
                        minimum: 30
                        maximum: 105
                        warning: 80
                        critical: 92
                        tooltip: "AMD Die Sensor " + label + ": " + Math.round(value) + " °C\nWarning: 80 °C · Critical: 92 °C"
                    }
                }

                // Legion Fans
                Repeater {
                    id: fans

                    model: (hw.count("legion.fans", hw.revision))

                    delegate: HistoryChart {
                        required property int index

                        windowSeconds: page.historyWindow
                        readonly property string label: String(hw.value("legion.fans[" + index + "].fan_label", hw.revision) ?? "")
                        readonly property int    speedMin: hw.value("legion.fans[" + index + "].fan_speed_min", hw.revision)
                        readonly property int    speedMax: hw.value("legion.fans[" + index + "].fan_speed_max", hw.revision) + 100

                        Layout.fillWidth: true
                        twoLines: true
                        seriesColor: "#60a5fa"
                        title: label + " [%1 RPM]"
                        minimum: speedMin
                        maximum: speedMax
                        warning: speedMin + (speedMax - 100 - speedMin) * 0.85
                        tooltip: label + ": " + Math.round(value) + " RPM\nRange: " + speedMin + " – " + speedMax + " RPM"
                    }
                }
            }
        }
    }
}
