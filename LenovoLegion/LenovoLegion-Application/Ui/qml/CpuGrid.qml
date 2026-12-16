// SPDX-License-Identifier: GPL-2.0
// Modern CPU Control grid with:
//  - Multi-CCD (die_id) grouping & one-click filter pills (All, CCD 1, CCD 2, ...) on dual-CCD AMD Ryzen,
//    or P/E core grouping on hybrid Intel CPUs,
//  - Batch controls for the active filter: Threads (Enabled/Disabled), Governor, and per-CCD/per-CPU EPP,
//  - Per-thread cards with Online switch, individual Governor & EPP dropdowns, and AMD Prefcore ranking badges.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0
import "CellLayout.js" as CellLayout

Section {
    id: grid

    property DataSource topology    // CPU_TOPOLOGY
    property DataSource smt         // CPU_SMT

    title: qsTr("Cores, Governor & Energy Performance Preference")
    applyBar: true
    stretchContent: true

    source: DataSource {
        id: options
        dataType: "CPU_OPTIONS"
    }

    readonly property int  cpuCount:    (options.count("cpus", options.revision))
    readonly property var  performance: (ranges("active_cpus_core"))
    readonly property var  efficient:   (ranges("active_cpus_atom"))
    readonly property bool hybrid:      performance.length > 0 && efficient.length > 0

    // Discover distinct physical dies (CCDs on AMD Ryzen, e.g. die_id 0 -> CCD 1, die_id 1 -> CCD 2)
    readonly property var dieIds: {
        const set = {}
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!options.daemonValue("cpus[" + cpu + "].cpu_online", options.revision))
                continue
            const d = options.daemonValue("cpus[" + cpu + "].die_id", options.revision)
            if (d !== undefined && d !== null)
                set[Number(d)] = true
        }
        return Object.keys(set).map(Number).sort((a, b) => a - b)
    }

    readonly property bool multiDie: !hybrid && dieIds.length > 1

    readonly property var  kinds:       (threadKinds())
    readonly property bool anyDisabled: kinds.includes("D")

    readonly property var filters: {
        let list = ["ALL"]
        if (multiDie) {
            for (let i = 0; i < dieIds.length; ++i)
                list.push("CCD " + (i + 1))
        } else if (hybrid) {
            list.push("Performance", "Efficiency")
        }
        if (anyDisabled)
            list.push("Enabled", "Disabled")
        return list
    }

    property string filter: "ALL"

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

    function threadKinds() {
        const result = []
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!options.daemonValue("cpus[" + cpu + "].cpu_online", options.revision)) {
                result.push("D")
            } else if (multiDie) {
                const dieIdx = dieIds.indexOf(Number(options.daemonValue("cpus[" + cpu + "].die_id", options.revision)))
                result.push("C" + Math.max(0, dieIdx))
            } else if (efficient.includes(cpu)) {
                result.push("E")
            } else {
                result.push("P")
            }
        }
        return result
    }

    function shownKinds() {
        if (filter === "Enabled") {
            return multiDie ? dieIds.map((_, i) => "C" + i) : ["P", "E"]
        }
        if (filter === "Disabled")
            return ["D"]
        if (filter === "Performance")
            return ["P"]
        if (filter === "Efficiency")
            return ["E"]
        if (filter.startsWith("CCD ")) {
            const idx = Number(filter.slice(4)) - 1
            return ["C" + idx]
        }
        return multiDie ? dieIds.map((_, i) => "C" + i).concat(["D"]) : ["P", "E", "D"]
    }

    function shown(cpu) {
        return shownKinds().includes(kinds[cpu])
    }

    function checkFilter() {
        if (filter === "ALL")
            return
        if (!filters.includes(filter)) {
            filter = "ALL"
            return
        }
        for (let cpu = 0; cpu < cpuCount; ++cpu)
            if (shown(cpu))
                return
        filter = "ALL"
    }

    onKindsChanged: checkFilter()
    onFiltersChanged: checkFilter()

    // Richest available EPP list across all online CPUs (avoids performance-locked CPU0 hiding real EPP choices)
    readonly property var availableEpps: {
        let best = []
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (kinds[cpu] === "D")
                continue
            const list = options.repeatedValues("cpus[" + cpu + "].available_energy_performance_preferences", options.revision)
                                .filter(v => String(v) !== "custom")
            if (list.length > best.length)
                best = list
        }
        return best
    }
    readonly property bool hasEpp: availableEpps.length > 0

    // Highest AMD Prefcore ranking across all online CPUs (0 if not exposed)
    readonly property int maxPrefcore: {
        let best = 0
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (options.present("cpus[" + cpu + "].prefcore_ranking", options.revision)) {
                const rank = Number(options.daemonValue("cpus[" + cpu + "].prefcore_ranking", options.revision) ?? 0)
                if (rank > best)
                    best = rank
            }
        }
        return best
    }

    function setOnline(enabled) {
        options.beginChanges()
        for (let cpu = 1; cpu < cpuCount; ++cpu)
            if (shown(cpu))
                options.field("cpus[" + cpu + "].cpu_online", options.revision).value = enabled
        options.endChanges()
    }

    readonly property string shownGovernor: {
        let governor = null
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!shown(cpu) || kinds[cpu] === "D")
                continue
            const value = options.value("cpus[" + cpu + "].governor", options.revision)
            if (value === undefined || value === "")
                continue
            if (governor !== null && governor !== value)
                return ""
            governor = value
        }
        return governor !== null ? governor : ""
    }

    readonly property string shownEpp: {
        let epp = null
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!shown(cpu) || kinds[cpu] === "D")
                continue
            const value = options.value("cpus[" + cpu + "].energy_performance_preference", options.revision)
            if (value === undefined || value === "")
                continue
            if (epp !== null && epp !== value)
                return ""
            epp = value
        }
        return epp !== null ? epp : ""
    }

    // True when at least one shown online CPU has a non-performance governor (so EPP can be changed)
    readonly property bool shownEppEditable: {
        if (!hasEpp)
            return false
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!shown(cpu) || kinds[cpu] === "D")
                continue
            if (options.value("cpus[" + cpu + "].governor", options.revision) !== "performance")
                return true
        }
        return false
    }

    readonly property FieldModel governorField: options.field("cpus[0].governor", options.revision)
    readonly property FieldModel eppField:      options.field("cpus[0].energy_performance_preference", options.revision)
    readonly property var        defaultGovernor: governorField !== null ? governorField.defaultValue : undefined
    readonly property string     defaultEpp: {
        if (availableEpps.includes("balance_performance")) return "balance_performance"
        if (availableEpps.includes("default"))             return "default"
        return ""
    }

    extraDefaults: cpuCount > 0
    readonly property bool smtOff: smt !== null && smt.value("active", smt.revision) === false

    extraAtDefault: {
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!smtOff && options.value("cpus[" + cpu + "].cpu_online", options.revision) === false)
                return false
            if (defaultGovernor !== undefined && kinds[cpu] !== "D"
                && options.value("cpus[" + cpu + "].governor", options.revision) !== defaultGovernor)
                return false
            if (defaultEpp.length > 0 && kinds[cpu] !== "D"
                && options.value("cpus[" + cpu + "].governor", options.revision) !== "performance"
                && options.present("cpus[" + cpu + "].energy_performance_preference", options.revision)
                && options.value("cpus[" + cpu + "].energy_performance_preference", options.revision) !== defaultEpp)
                return false
        }
        return true
    }

    onResetExtraDefaults: {
        options.beginChanges()
        if (!smtOff)
            for (let cpu = 1; cpu < cpuCount; ++cpu)
                options.field("cpus[" + cpu + "].cpu_online", options.revision).value = true

        if (defaultGovernor !== undefined)
            for (let cpu = 0; cpu < cpuCount; ++cpu)
                if (kinds[cpu] !== "D")
                    options.field("cpus[" + cpu + "].governor", options.revision).value = defaultGovernor

        if (defaultEpp.length > 0)
            for (let cpu = 0; cpu < cpuCount; ++cpu)
                if (kinds[cpu] !== "D" && options.present("cpus[" + cpu + "].energy_performance_preference", options.revision))
                    options.field("cpus[" + cpu + "].energy_performance_preference", options.revision).value = defaultEpp
        options.endChanges()
    }

    function setGovernor(governor) {
        options.beginChanges()
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (shown(cpu) && kinds[cpu] !== "D") {
                options.field("cpus[" + cpu + "].governor", options.revision).value = governor
                // Performance governor locks EPP to performance in kernel
                if (governor === "performance" && options.present("cpus[" + cpu + "].energy_performance_preference", options.revision))
                    options.field("cpus[" + cpu + "].energy_performance_preference", options.revision).value = "performance"
            }
        }
        options.endChanges()
    }

    function setEpp(epp) {
        options.beginChanges()
        for (let cpu = 0; cpu < cpuCount; ++cpu) {
            if (!shown(cpu) || kinds[cpu] === "D")
                continue
            if (!options.present("cpus[" + cpu + "].energy_performance_preference", options.revision))
                continue
            const curGov = options.value("cpus[" + cpu + "].governor", options.revision)
            if (curGov === "performance" && epp !== "performance")
                continue
            options.field("cpus[" + cpu + "].energy_performance_preference", options.revision).value = epp
        }
        options.endChanges()
    }

    readonly property string shownOnline: {
        let online = null
        for (let cpu = 1; cpu < cpuCount; ++cpu) {
            if (!shown(cpu))
                continue
            const value = options.value("cpus[" + cpu + "].cpu_online", options.revision) === true
            if (online !== null && online !== value)
                return ""
            online = value
        }
        return online === null ? "None" : online ? "Enabled" : "Disabled"
    }

    readonly property bool smtSettable: smt !== null && (smt.count("settable_controls", smt.revision)) > 0

    // Row 1: One-click Filter Pills (All / CCD 1 / CCD 2 / ...) + SMT toggle on right
    RowLayout {
        Layout.fillWidth: true
        spacing: 8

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
                        text: pill.modelData === "ALL" ? qsTr("All Threads")
                            : pill.modelData === "Performance" ? qsTr("Performance")
                            : pill.modelData === "Efficiency" ? qsTr("Efficiency")
                            : pill.modelData === "Enabled" ? qsTr("Enabled")
                            : pill.modelData === "Disabled" ? qsTr("Disabled")
                            : pill.modelData
                        font.bold: pill.active
                        font.pixelSize: theme.fontPixelSize - 1
                        color: pill.active ? theme.text : theme.subtext
                    }
                }
            }
        }

        RowLayout {
            visible: grid.smtSettable
            spacing: 8

            Label {
                text: "SMT"
                font.bold: true
                color: theme.subtext

                HoverHandler { id: smtHover }

                ThemedToolTip {
                    readonly property FieldModel control: grid.smt !== null ? grid.smt.field("control", grid.smt.revision) : null
                    visible: smtHover.hovered && text.length > 0
                    delay: 450
                    text: control !== null ? control.tooltip : ""
                }
            }

            ThemedSwitch {
                checked: grid.smt !== null && (grid.smt.value("active", grid.smt.revision)) !== false
                onToggled: {
                    grid.smt.applyValues({ "control": checked ? "on" : "off" })
                    checked = Qt.binding(() => grid.smt !== null && (grid.smt.value("active", grid.smt.revision)) !== false)
                }
            }
        }
    }

    // Row 2: Batch Controls applied to the selected filter (All / CCD 1 / CCD 2)
    Rectangle {
        Layout.fillWidth: true
        implicitHeight: batchFlow.implicitHeight + 16
        radius: theme.inputRadius
        color: theme.chartBackground
        border.width: 1
        border.color: theme.groupBorder

        Flow {
            id: batchFlow

            anchors.left: parent.left
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: 12
            anchors.rightMargin: 12
            spacing: 14

            RowLayout {
                spacing: 8

                Label {
                    text: qsTr("Threads")
                    color: theme.subtext
                }

                ThemedComboBox {
                    id: onlineCombo

                    implicitWidth: 132
                    model: [qsTr("Enabled"), qsTr("Disabled")]
                    currentIndex: grid.shownOnline === "Enabled" ? 0 : grid.shownOnline === "Disabled" ? 1 : -1
                    displayText: currentIndex >= 0 ? currentText : grid.shownOnline === "None" ? qsTr("No threads") : qsTr("Mixed")
                    enabled: grid.shownOnline !== "None"
                    onActivated: index => {
                        grid.setOnline(index === 0)
                        currentIndex = Qt.binding(() => grid.shownOnline === "Enabled" ? 0 : grid.shownOnline === "Disabled" ? 1 : -1)
                    }

                    ThemedToolTip {
                        visible: parent.hovered
                        delay: 450
                        text: qsTr("Enable or disable all threads in the active filter (CPU 0 stays online).")
                    }
                }
            }

            RowLayout {
                spacing: 8

                Label {
                    text: qsTr("Governor")
                    color: theme.subtext
                }

                ThemedComboBox {
                    id: governorCombo

                    readonly property var governors: (options.repeatedValues("cpus[0].available_governors", options.revision))

                    implicitWidth: 164
                    model: governors
                    currentIndex: governors.indexOf(grid.shownGovernor)
                    displayText: grid.shownGovernor !== "" ? grid.shownGovernor : governors.length > 0 ? qsTr("Mixed") : ""
                    onModelChanged: currentIndex = Qt.binding(() => governorCombo.governors.indexOf(grid.shownGovernor))
                    onActivated: index => {
                        grid.setGovernor(textAt(index))
                        currentIndex = Qt.binding(() => governorCombo.governors.indexOf(grid.shownGovernor))
                    }

                    ThemedToolTip {
                        visible: parent.hovered && text.length > 0
                        delay: 450
                        text: grid.governorField !== null ? grid.governorField.tooltip : ""
                    }
                }
            }

            RowLayout {
                visible: grid.hasEpp
                spacing: 8

                Label {
                    text: qsTr("EPP")
                    color: theme.subtext
                }

                ThemedComboBox {
                    id: eppCombo

                    implicitWidth: 196
                    model: grid.availableEpps
                    enabled: grid.shownEppEditable
                    currentIndex: grid.availableEpps.indexOf(grid.shownEpp)
                    displayText: !enabled ? qsTr("performance (locked)")
                               : grid.shownEpp !== "" ? grid.shownEpp : qsTr("Mixed")
                    onModelChanged: currentIndex = Qt.binding(() => grid.availableEpps.indexOf(grid.shownEpp))
                    onActivated: index => {
                        grid.setEpp(textAt(index))
                        currentIndex = Qt.binding(() => grid.availableEpps.indexOf(grid.shownEpp))
                    }

                    ThemedToolTip {
                        visible: parent.hovered
                        delay: 450
                        text: !eppCombo.enabled
                            ? qsTr("All shown threads use the performance governor, which locks EPP to performance. Switch Governor to powersave first.")
                            : qsTr("Batch Energy Performance Preference for shown threads (threads using performance governor remain locked to performance).")
                    }
                }
            }
        }
    }

    readonly property var shownThreads: {
        const result = []
        for (let cpu = 0; cpu < cpuCount; ++cpu)
            if (shown(cpu))
                result.push(cpu)
        return result
    }

    function threadDetails(cpu) {
        const field = { "core": "cpu_core_id", "cluster": "cluster_id", "die": "die_id", "package": "physical_package_id" }
        const id    = (thread, name) => kinds[thread] === "D" ? undefined : options.daemonValue("cpus[" + thread + "]." + field[name], options.revision)
        const kind  = kinds[cpu]
        const label = kind.startsWith("C") ? ("CCD " + (Number(kind.slice(1)) + 1) + " thread")
                    : ({ "P": hybrid ? "Performance thread" : "Thread", "E": "Efficiency thread", "D": "Disabled thread" })[kind]
        const lines = ["CPU " + cpu + " · " + label]

        if (kind !== "D") {
            lines.push(CellLayout.topologyText(cpu, cpuCount, id))

            const governor = options.value("cpus[" + cpu + "].governor", options.revision)
            const epp      = options.value("cpus[" + cpu + "].energy_performance_preference", options.revision)

            lines.push("")
            lines.push("Governor: " + (governor !== undefined && governor !== "" ? governor : "—"))
            if (options.present("cpus[" + cpu + "].energy_performance_preference", options.revision))
                lines.push("EPP: " + (epp !== undefined && epp !== "" ? epp : "—"))

            if (options.present("cpus[" + cpu + "].prefcore_ranking", options.revision)) {
                const rank = Number(options.daemonValue("cpus[" + cpu + "].prefcore_ranking", options.revision))
                lines.push("Prefcore ranking: " + rank + (grid.maxPrefcore > 0 && rank >= grid.maxPrefcore - 10 ? " (top preferred core)" : ""))
            }
        } else {
            lines.push("")
            lines.push("Offline: the thread runs no tasks and saves power")
        }

        if (cpu === 0)
            lines.push("CPU 0 cannot be switched off")

        const online   = options.field("cpus[" + cpu + "].cpu_online", options.revision)
        const governor = options.field("cpus[" + cpu + "].governor", options.revision)
        const eppFld   = options.field("cpus[" + cpu + "].energy_performance_preference", options.revision)

        if ((online !== null && online.modified) || (governor !== null && governor.modified) || (eppFld !== null && eppFld.modified))
            lines.push("● Pending change (click Apply)")

        return lines.join("\n")
    }

    readonly property int cellWidth: 236

    function groupName(kind, count) {
        if (kind.startsWith("C"))
            return qsTr("CCD %1 · %2 threads").arg(Number(kind.slice(1)) + 1).arg(count)
        switch (kind) {
        case "P": return (hybrid ? qsTr("Performance") : qsTr("Enabled")) + " (" + count + ")"
        case "E": return qsTr("Efficiency") + " (" + count + ")"
        default:  return qsTr("Disabled") + " (" + count + ")"
        }
    }

    ScrollArea {
        GridLayout {
            id: cells

            readonly property int cellColumns: Math.max(1, Math.min(6, Math.floor((width + columnSpacing) / (grid.cellWidth + columnSpacing))))
            readonly property var kindOrder: grid.multiDie ? grid.dieIds.map((_, i) => "C" + i).concat(["D"]) : ["P", "E", "D"]
            readonly property var placement: CellLayout.place(kindOrder.map(kind => grid.shownThreads.filter(cpu => grid.kinds[cpu] === kind)), cellColumns)
            readonly property int firstRow: placement.groups.length > 1 ? 1 : 0

            Layout.fillWidth: true
            rowSpacing: 8
            columnSpacing: 8

            Repeater {
                model: cells.firstRow > 0 ? cells.placement.groups : []

                delegate: Label {
                    required property var modelData
                    readonly property string grpKind: cells.kindOrder[modelData.index]

                    Layout.row: 0
                    Layout.column: modelData.column
                    Layout.columnSpan: modelData.span
                    Layout.topMargin: 4
                    text: grid.groupName(grpKind, modelData.count)
                    font.bold: true
                    color: grpKind === "C0" ? "#4cc2ff" : grpKind === "C1" ? "#f59e0b" : theme.text
                }
            }

            Repeater {
                model: grid.cpuCount

                delegate: ThreadCard {
                    id: thread

                    required property int index

                    readonly property FieldModel onlineField:   (options.field("cpus[" + index + "].cpu_online", options.revision))
                    readonly property FieldModel governorField: (options.field("cpus[" + index + "].governor", options.revision))
                    readonly property FieldModel eppField:      (options.field("cpus[" + index + "].energy_performance_preference", options.revision))
                    readonly property var        coreId:        options.daemonValue("cpus[" + index + "].cpu_core_id", options.revision)
                    readonly property bool       hasPrefcore:   options.present("cpus[" + index + "].prefcore_ranking", options.revision)
                    readonly property int        prefcoreRank:  hasPrefcore ? Number(options.daemonValue("cpus[" + index + "].prefcore_ranking", options.revision) ?? 0) : 0
                    readonly property bool       topPrefcore:   hasPrefcore && grid.maxPrefcore > 0 && prefcoreRank >= grid.maxPrefcore - 10
                    readonly property bool       hasThreadEpp:  options.present("cpus[" + index + "].energy_performance_preference", options.revision) && grid.availableEpps.length > 0
                    readonly property bool       govIsPerf:     governorField !== null && governorField.value === "performance"

                    readonly property var position: cells.placement.positions[index] !== undefined ? cells.placement.positions[index] : [0, 0]

                    Layout.row: position[0] + cells.firstRow
                    Layout.column: position[1]
                    Layout.fillWidth: true
                    Layout.preferredWidth: grid.cellWidth

                    visible: grid.shown(index)

                    cpu: index
                    kind: grid.kinds[index]
                    modified: (onlineField !== null && onlineField.modified)
                           || (governorField !== null && governorField.modified)
                           || (eppField !== null && eppField.modified)
                    badgeText: hasPrefcore ? (topPrefcore ? "★ " + prefcoreRank : String(prefcoreRank)) : ""
                    badgeHighlight: topPrefcore
                    subtitle: kind === "D" ? qsTr("Disabled")
                            : qsTr("Core %1").arg(coreId) + (grid.multiDie ? " · CCD " + (Number(kind.slice(1)) + 1) : "")
                    details: grid.threadDetails(index)

                    headerContent: ThemedSwitch {
                        checked: thread.onlineField !== null && thread.onlineField.value === true
                        enabled: thread.index !== 0
                        onToggled: {
                            thread.onlineField.value = checked
                            checked = Qt.binding(() => thread.onlineField !== null && thread.onlineField.value === true)
                        }
                    }

                    // Per-thread Governor and EPP controls (for online threads)
                    RowLayout {
                        Layout.fillWidth: true
                        visible: thread.kind !== "D"
                        spacing: 5

                        ThemedComboBox {
                            id: threadGovCombo

                            readonly property var govs: options.repeatedValues("cpus[" + thread.index + "].available_governors", options.revision)

                            Layout.fillWidth: true
                            Layout.preferredWidth: 1
                            implicitHeight: 26
                            visible: govs.length > 0
                            model: govs
                            currentIndex: thread.governorField !== null ? govs.indexOf(String(thread.governorField.value)) : -1
                            onModelChanged: currentIndex = Qt.binding(() => thread.governorField !== null ? threadGovCombo.govs.indexOf(String(thread.governorField.value)) : -1)
                            onActivated: idx => {
                                const val = textAt(idx)
                                options.beginChanges()
                                thread.governorField.value = val
                                if (val === "performance" && thread.hasThreadEpp)
                                    thread.eppField.value = "performance"
                                options.endChanges()
                                currentIndex = Qt.binding(() => thread.governorField !== null ? threadGovCombo.govs.indexOf(String(thread.governorField.value)) : -1)
                            }
                        }

                        ThemedComboBox {
                            id: threadEppCombo

                            Layout.fillWidth: true
                            Layout.preferredWidth: 1.25
                            implicitHeight: 26
                            visible: thread.hasThreadEpp
                            enabled: !thread.govIsPerf
                            model: grid.availableEpps
                            currentIndex: thread.eppField !== null ? grid.availableEpps.indexOf(String(thread.eppField.value)) : -1
                            displayText: thread.govIsPerf ? "performance" : (currentIndex >= 0 ? currentText : (thread.eppField !== null ? String(thread.eppField.value) : ""))
                            onModelChanged: currentIndex = Qt.binding(() => thread.eppField !== null ? grid.availableEpps.indexOf(String(thread.eppField.value)) : -1)
                            onActivated: idx => {
                                thread.eppField.value = textAt(idx)
                                currentIndex = Qt.binding(() => thread.eppField !== null ? grid.availableEpps.indexOf(String(thread.eppField.value)) : -1)
                            }
                        }
                    }
                }
            }
        }
    }
}
