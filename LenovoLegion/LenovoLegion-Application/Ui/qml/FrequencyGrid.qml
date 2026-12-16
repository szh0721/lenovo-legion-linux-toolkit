// SPDX-License-Identifier: GPL-2.0
// Modern CPU Frequency Limits grid with:
//  - Multi-CCD (die_id) grouping & one-click filter pills (All, CCD 1, CCD 2, ...) on dual-CCD AMD Ryzen,
//    or P/E grouping on hybrid Intel CPUs,
//  - Batch Min/Max sliders + Presets applied strictly to the active filter (e.g. cap CCD 2 at 4800 MHz while keeping CCD 1 at 5535 MHz),
//  - Filtered, CCD-grouped thread cards with dual-handle range sliders.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0
import "CellLayout.js" as CellLayout

Section {
    id: grid

    property DataSource topology    // CPU_TOPOLOGY

    title: qsTr("CPU Frequency Limits")
    applyBar: true
    stretchContent: true

    source: DataSource {
        id: frequency
        dataType: "CPU_FREQUENCY"
    }

    readonly property var  performance: (topology.count("active_cpus_core", topology.revision) > 0 ? ranges("active_cpus_core") : ranges("active_cpus"))
    readonly property var  efficient:   (ranges("active_cpus_atom"))
    readonly property var  threads:     performance.concat(efficient)
    readonly property bool hybrid:      topology.count("active_cpus_core", topology.revision) > 0 && efficient.length > 0

    // Discover distinct physical dies (CCDs on AMD Ryzen)
    readonly property var dieIds: {
        const set = {}
        for (const cpu of threads) {
            const d = frequency.daemonValue("cpus[" + cpu + "].die_id", frequency.revision)
            if (d !== undefined && d !== null)
                set[Number(d)] = true
        }
        return Object.keys(set).map(Number).sort((a, b) => a - b)
    }

    readonly property bool multiDie: !hybrid && dieIds.length > 1

    readonly property var filters: {
        if (multiDie) {
            const list = ["All"]
            for (let i = 0; i < dieIds.length; ++i)
                list.push("CCD " + (i + 1))
            return list
        }
        return hybrid ? ["All", "Performance", "Efficiency"] : ["All"]
    }

    property string filter: "All"

    onFiltersChanged: if (!filters.includes(filter)) filter = "All"

    readonly property int rangeMin: (threadsRange(targets(), true))
    readonly property int rangeMax: (threadsRange(targets(), false))

    property int globalMin: 0
    property int globalMax: 0

    readonly property int presetStep: 500
    readonly property var presets: {
        const result = [{ text: qsTr("Full range"), kind: "full", level: 0 }]
        const cpus   = targets()

        if (cpus.length > 0 && cpus.every(cpu => baseFrequency(cpu) > 0))
            result.push({ text: qsTr("Base frequency (no boost)"), kind: "base", level: 0 })

        const first = Math.ceil((rangeMin + 1) / presetStep) * presetStep
        const levels = []

        for (let level = first; level < rangeMax; level += presetStep)
            levels.push(level)

        for (const level of levels)
            result.push({ text: qsTr("Up to %1 GHz").arg((level / 1000).toFixed(1)), kind: "upTo", level: level })

        for (const level of levels)
            result.push({ text: qsTr("Fixed %1 GHz").arg((level / 1000).toFixed(1)), kind: "fixed", level: level })

        return result
    }

    function dieIndexOf(cpu) {
        const d = frequency.daemonValue("cpus[" + cpu + "].die_id", frequency.revision)
        const idx = dieIds.indexOf(Number(d))
        return Math.max(0, idx)
    }

    function kind(cpu) {
        if (multiDie)
            return "C" + dieIndexOf(cpu)
        return efficient.includes(cpu) ? "E" : "P"
    }

    function threadsOfDie(dieIdx) {
        return threads.filter(cpu => dieIndexOf(cpu) === dieIdx)
    }

    function targets() {
        if (filter.startsWith("CCD ")) {
            const idx = Number(filter.slice(4)) - 1
            return threadsOfDie(idx)
        }
        switch (filter) {
        case "Performance": return performance
        case "Efficiency":  return efficient
        default:            return threads
        }
    }

    function threadDetails(cpu) {
        const field = { "core": "core_id", "cluster": "cluster_id", "die": "die_id", "package": "physical_package_id" }
        const id    = (thread, name) => frequency.daemonValue("cpus[" + thread + "]." + field[name], frequency.revision)
        const min   = minField(cpu)
        const max   = maxField(cpu)
        const label = multiDie ? ("CCD " + (dieIndexOf(cpu) + 1) + " thread")
                    : (kind(cpu) === "E" ? "Efficiency thread" : hybrid ? "Performance thread" : "Thread")
        const lines = ["CPU " + cpu + " · " + label,
                       CellLayout.topologyText(cpu, frequency.count("cpus", frequency.revision), id), ""]

        if (min !== null && max !== null) {
            lines.push("Limits: " + min.value + " – " + max.value + " MHz")
            lines.push("Hardware range: " + min.min + " – " + max.max + " MHz")
        }

        const base = baseFrequency(cpu)
        if (base > 0)
            lines.push("Base: " + base + " MHz" + (max !== null && max.max > base ? ", boost up to " + max.max + " MHz" : ""))

        const current = frequency.value("cpus[" + cpu + "].scaling_cur_freq", frequency.revision)
        if (current !== undefined && current > 0)
            lines.push("Current: " + Math.round(current / 1000) + " MHz (when loaded)")

        if ((min !== null && min.modified) || (max !== null && max.modified))
            lines.push("● Pending change (click Apply)")

        return lines.join("\n")
    }

    readonly property int cellWidth: 280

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

    function minField(cpu) { return frequency.field("cpus[" + cpu + "].scaling_min_freq", frequency.revision) }
    function maxField(cpu) { return frequency.field("cpus[" + cpu + "].scaling_max_freq", frequency.revision) }

    function threadsRange(cpus, minimum) {
        let result = minimum ? Number.MAX_VALUE : 0
        for (const cpu of cpus) {
            const field = minField(cpu)
            if (field === null || field.min === undefined)
                continue
            result = minimum ? Math.min(result, field.min) : Math.max(result, field.max)
        }
        return result === Number.MAX_VALUE ? 0 : result
    }

    function clampToRange(value) {
        const cpus = targets()
        return Math.max(threadsRange(cpus, true), Math.min(threadsRange(cpus, false), value))
    }

    function setThreadMin(cpu, value) {
        const min = minField(cpu)
        const max = maxField(cpu)
        const level = Math.max(min.min, Math.min(min.max, value))

        frequency.beginChanges()
        min.value = level
        if (max.value < level)
            max.value = level
        frequency.endChanges()
    }

    function setThreadMax(cpu, value) {
        const min = minField(cpu)
        const max = maxField(cpu)
        const level = Math.max(max.min, Math.min(max.max, value))

        frequency.beginChanges()
        max.value = level
        if (min.value > level)
            min.value = level
        frequency.endChanges()
    }

    function setGlobalMin(value) {
        value = clampToRange(value)
        globalMin = value

        frequency.beginChanges()
        if (globalMax < value)
            setGlobalMax(value)
        for (const cpu of targets())
            setThreadMin(cpu, value)
        frequency.endChanges()
    }

    function setGlobalMax(value) {
        value = clampToRange(value)
        globalMax = value

        frequency.beginChanges()
        if (globalMin > value)
            setGlobalMin(value)
        for (const cpu of targets())
            setThreadMax(cpu, value)
        frequency.endChanges()
    }

    extraDefaults: targets().length > 0
    extraAtDefault: targets().every(cpu => minField(cpu) === null || (minField(cpu).isDefault && maxField(cpu).isDefault))
    onResetExtraDefaults: setPreset(presets[0])

    function baseFrequency(cpu) {
        const value = frequency.value("cpus[" + cpu + "].base_freq", frequency.revision)
        return value !== undefined ? Math.ceil(value / 1000) : 0
    }

    function presetLimits(preset, cpu) {
        const min = minField(cpu)
        const max = maxField(cpu)
        const clamp = value => Math.max(min.min, Math.min(max.max, value))

        switch (preset.kind) {
        case "base":  return { min: min.min, max: clamp(baseFrequency(cpu)) }
        case "upTo":  return { min: min.min, max: clamp(preset.level) }
        case "fixed": return { min: clamp(preset.level), max: clamp(preset.level) }
        default:      return { min: min.min, max: max.max }
        }
    }

    readonly property int shownPreset: {
        const cpus = targets().filter(cpu => minField(cpu) !== null && maxField(cpu) !== null)
        if (cpus.length === 0)
            return -1

        for (let index = 0; index < presets.length; ++index) {
            if (cpus.every(cpu => {
                const limits = presetLimits(presets[index], cpu)
                return minField(cpu).value === limits.min && maxField(cpu).value === limits.max
            }))
                return index
        }
        return -1
    }

    function setPreset(preset) {
        const cpus = targets().filter(cpu => minField(cpu) !== null && maxField(cpu) !== null)
        if (cpus.length === 0)
            return

        frequency.beginChanges()
        for (const cpu of cpus) {
            const limits = presetLimits(preset, cpu)
            minField(cpu).value = limits.min
            maxField(cpu).value = limits.max
        }
        frequency.endChanges()

        const limits = presetLimits(preset, cpus[0])
        globalMin = limits.min
        globalMax = limits.max
    }

    function syncGlobalFromTargets() {
        const cpus = targets()
        if (cpus.length === 0)
            return

        const min = minField(cpus[0])
        const max = maxField(cpus[0])
        if (min !== null && max !== null && min.value !== undefined && max.value !== undefined) {
            globalMin = min.value
            globalMax = max.value
        }
    }

    function resetGlobal() {
        if (frequency.dirty || threads.length === 0)
            return
        syncGlobalFromTargets()
    }

    Component.onCompleted: resetGlobal()
    onThreadsChanged: resetGlobal()
    onFilterChanged: syncGlobalFromTargets()

    Connections {
        target: frequency
        function onMessageChanged() { grid.resetGlobal() }
    }

    TextMetrics {
        id: valueWidth
        font.pixelSize: theme.fontPixelSize
        text: grid.rangeMax + " MHz"
    }

    // One-click Filter Pills (All / CCD 1 / CCD 2 / ...) + Preset selector
    RowLayout {
        Layout.fillWidth: true
        spacing: 10

        Flow {
            Layout.fillWidth: true
            spacing: 6

            Repeater {
                model: grid.filters

                delegate: AbstractButton {
                    id: pill

                    required property string modelData
                    readonly property bool active: grid.filter === modelData
                    readonly property color pillAccent: modelData === "CCD 1" ? "#4cc2ff"
                                                      : modelData === "CCD 2" ? "#f59e0b"
                                                      : theme.accent

                    implicitHeight: 30
                    implicitWidth: pillLabel.implicitWidth + 24
                    hoverEnabled: true
                    onClicked: grid.filter = modelData

                    background: Rectangle {
                        radius: 15
                        color: pill.active ? Qt.rgba(pill.pillAccent.r, pill.pillAccent.g, pill.pillAccent.b, theme.dark ? 0.22 : 0.14)
                             : pill.hovered ? theme.itemHoverBackground : theme.base
                        border.width: 1
                        border.color: pill.active ? pill.pillAccent : theme.groupBorder
                    }

                    contentItem: Label {
                        id: pillLabel
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        text: pill.modelData === "All" ? qsTr("All Threads")
                            : pill.modelData === "Performance" ? qsTr("Performance")
                            : pill.modelData === "Efficiency" ? qsTr("Efficiency")
                            : pill.modelData
                        font.bold: pill.active
                        font.pixelSize: theme.fontPixelSize - 1
                        color: pill.active ? theme.text : theme.subtext
                    }
                }
            }
        }

        Label {
            text: qsTr("Preset")
            color: theme.subtext
        }

        ThemedComboBox {
            id: presetCombo

            implicitWidth: 210
            model: grid.presets
            textRole: "text"
            currentIndex: grid.shownPreset
            displayText: currentIndex >= 0 ? currentText : qsTr("Custom")
            onActivated: index => {
                grid.setPreset(grid.presets[index])
                currentIndex = Qt.binding(() => grid.shownPreset)
            }

            ThemedToolTip {
                visible: parent.hovered
                delay: 450
                text: qsTr("Quick frequency limits for the active filter (e.g. cap CCD 2 independently while keeping CCD 1 unlocked).")
            }
        }
    }

    // Batch Min / Max Sliders panel
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: slidersGrid.implicitHeight + 18
        radius: theme.inputRadius
        color: theme.chartBackground
        border.width: 1
        border.color: theme.groupBorder

        GridLayout {
            id: slidersGrid

            anchors.fill: parent
            anchors.margins: 10
            columns: 3
            columnSpacing: 12
            rowSpacing: 6

            Label {
                text: (grid.filter === "All" ? qsTr("All") : grid.filter) + " " + qsTr("Min")
                color: theme.subtext
            }

            ThemedSlider {
                Layout.fillWidth: true
                from: grid.rangeMin
                to: grid.rangeMax
                stepSize: 1
                value: Math.max(from, Math.min(to, grid.globalMin))
                onMoved: grid.setGlobalMin(Math.round(value))
            }

            Label {
                Layout.preferredWidth: valueWidth.advanceWidth + 8
                text: grid.globalMin + " MHz"
                font.bold: true
                horizontalAlignment: Text.AlignRight
            }

            Label {
                text: (grid.filter === "All" ? qsTr("All") : grid.filter) + " " + qsTr("Max")
                color: theme.subtext
            }

            ThemedSlider {
                Layout.fillWidth: true
                from: grid.rangeMin
                to: grid.rangeMax
                stepSize: 1
                value: Math.max(from, Math.min(to, grid.globalMax))
                onMoved: grid.setGlobalMax(Math.round(value))
            }

            Label {
                Layout.preferredWidth: valueWidth.advanceWidth + 8
                text: grid.globalMax + " MHz"
                font.bold: true
                horizontalAlignment: Text.AlignRight
            }
        }
    }

    // Grouped Thread Cards (CCD 1 / CCD 2 or Performance / Efficiency)
    ScrollArea {
        GridLayout {
            id: cells

            readonly property int cellColumns: Math.max(1, Math.min(4, Math.floor((width + columnSpacing) / (grid.cellWidth + columnSpacing))))
            readonly property var activeTargets: grid.targets()

            readonly property var groupLists: {
                if (grid.multiDie)
                    return grid.dieIds.map((_, i) => activeTargets.filter(cpu => grid.dieIndexOf(cpu) === i))
                return [
                    activeTargets.filter(cpu => grid.performance.includes(cpu)),
                    activeTargets.filter(cpu => grid.efficient.includes(cpu))
                ]
            }

            readonly property var placement: CellLayout.place(groupLists, cellColumns)
            readonly property int firstRow: placement.groups.length > 1 ? 1 : 0

            Layout.fillWidth: true
            rowSpacing: 8
            columnSpacing: 8

            Repeater {
                model: cells.firstRow > 0 ? cells.placement.groups : []

                delegate: Label {
                    required property var modelData

                    Layout.row: 0
                    Layout.column: modelData.column
                    Layout.columnSpan: modelData.span
                    Layout.topMargin: 4
                    text: grid.multiDie
                        ? qsTr("CCD %1 · %2 threads").arg(modelData.index + 1).arg(modelData.count)
                        : ((modelData.index === 0 ? qsTr("Performance") : qsTr("Efficiency")) + " (" + modelData.count + ")")
                    font.bold: true
                    color: grid.multiDie ? (modelData.index === 0 ? "#4cc2ff" : "#f59e0b") : theme.text
                }
            }

            Repeater {
                model: grid.threads

                delegate: ThreadCard {
                    id: thread

                    required property int modelData

                    readonly property FieldModel minModel: (grid.minField(modelData))
                    readonly property FieldModel maxModel: (grid.maxField(modelData))
                    readonly property var        coreId:   frequency.daemonValue("cpus[" + modelData + "].core_id", frequency.revision)
                    readonly property bool       shownInFilter: cells.placement.positions[modelData] !== undefined
                    readonly property var        position: shownInFilter ? cells.placement.positions[modelData] : [0, 0]

                    Layout.row: position[0] + cells.firstRow
                    Layout.column: position[1]
                    Layout.fillWidth: true
                    Layout.preferredWidth: grid.cellWidth

                    visible: shownInFilter

                    cpu: modelData
                    kind: grid.kind(modelData)
                    modified: (minModel !== null && minModel.modified) || (maxModel !== null && maxModel.modified)
                    subtitle: qsTr("Core %1").arg(coreId)
                              + (grid.multiDie ? " · CCD " + (grid.dieIndexOf(modelData) + 1) : "")
                              + (grid.baseFrequency(modelData) > 0 ? qsTr(" · base %1 MHz").arg(grid.baseFrequency(modelData)) : "")
                    details: grid.threadDetails(modelData)

                    headerContent: Row {
                        Label {
                            text: thread.minModel !== null ? thread.minModel.value : ""
                            font.bold: thread.minModel !== null && thread.minModel.modified
                            color: thread.minModel !== null && thread.minModel.modified ? theme.modified : theme.listText
                        }

                        Label {
                            text: " – "
                            color: theme.subtext
                        }

                        Label {
                            text: thread.maxModel !== null ? thread.maxModel.value + " MHz" : ""
                            font.bold: thread.maxModel !== null && thread.maxModel.modified
                            color: thread.maxModel !== null && thread.maxModel.modified ? theme.modified : theme.listText
                        }
                    }

                    ThemedRangeSlider {
                        id: range

                        Layout.fillWidth: true
                        enabled: thread.minModel !== null && thread.maxModel !== null
                        from: thread.minModel !== null ? thread.minModel.min : 0
                        to: thread.maxModel !== null ? thread.maxModel.max : 1
                        stepSize: 1
                        snapMode: RangeSlider.SnapAlways
                        first.value: thread.minModel !== null ? range.inRange(thread.minModel.value) : 0
                        second.value: thread.maxModel !== null ? range.inRange(thread.maxModel.value) : 1

                        function inRange(value) {
                            return Math.max(from, Math.min(to, value))
                        }

                        first.onMoved: {
                            grid.setThreadMin(thread.cpu, Math.round(first.value))
                            first.value = Qt.binding(() => thread.minModel !== null ? range.inRange(thread.minModel.value) : 0)
                        }
                        second.onMoved: {
                            grid.setThreadMax(thread.cpu, Math.round(second.value))
                            second.value = Qt.binding(() => thread.maxModel !== null ? range.inRange(thread.maxModel.value) : 1)
                        }
                    }
                }
            }
        }
    }
}
