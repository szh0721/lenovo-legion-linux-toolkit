// SPDX-License-Identifier: GPL-2.0
// Modern Fluent smooth antialiased gradient area chart for live & daemon-history telemetry:
//  - Crisp theme-aware dark/light card surface with subtle 1px border,
//  - Compact header with metric name and bold live value tinted by normal/warning/critical level,
//  - Smooth polyline + vertical translucent gradient fill + live point dot,
//  - Supports both 1-min live ring buffer and 10/30-min peak-preserving daemon history windows.
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Rectangle {
    id: chart

    property string title                // e.g. "CPU Power [%1 W]"
    property real   minimum: 0
    property real   maximum: 100
    property string tooltip
    property int    fieldWidth: 0        // zero-padded width (frequencies: 4)
    property bool   twoLines: false      // name & value stacked or inline
    property int    sampleInterval: 500  // ms between live samples
    property color  seriesColor: theme.accent

    // Thresholds (NaN = disabled): above warning -> amber, above critical -> red
    property real   warning: NaN
    property real   critical: NaN

    function level(val) {
        if (!isNaN(critical) && val >= critical)
            return "critical"
        if (!isNaN(warning) && val >= warning)
            return "warning"
        return "normal"
    }

    function levelColor(lvl) {
        if (lvl === "critical") return theme.danger
        if (lvl === "warning")  return theme.warning
        return chart.seriesColor
    }

    readonly property string currentLevel: level(chart.value)
    readonly property color  activeColor:  levelColor(currentLevel)

    readonly property string valueText: chart.fieldWidth > 0
        ? String(Math.round(chart.value)).padStart(chart.fieldWidth, "0")
        : String(Math.round(chart.value))

    readonly property string metricName: {
        const idx = chart.title.indexOf(" [")
        return idx >= 0 ? chart.title.substring(0, idx) : chart.title
    }

    readonly property string metricValueWithUnit: {
        const idx = chart.title.indexOf(" [")
        if (idx < 0)
            return chart.valueText
        return chart.title.substring(idx + 2).replace("]", "").arg(chart.valueText)
    }

    readonly property int samples: 100
    property var          history: []
    property real         value: minimum

    property int          windowSeconds: 0

    readonly property int longSamples: 1800
    property var          longHistory: []
    property real         pendingMax: NaN
    property int          pendingMs: 0
    property int          totalSeconds: 0

    function seed(values) {
        longHistory = values.slice(-longSamples)
        totalSeconds = values.length
        canvas.requestPaint()
    }

    function push(newValue) {
        value = newValue

        const values = history.length === samples ? history.slice(1) : history.slice()
        values.push(newValue)
        history = values

        pendingMax = isNaN(pendingMax) ? newValue : Math.max(pendingMax, newValue)
        pendingMs += sampleInterval

        if (pendingMs >= 1000) {
            const seconds = longHistory.length >= longSamples
                ? longHistory.slice(longHistory.length - longSamples + 1)
                : longHistory.slice()

            seconds.push(pendingMax)
            longHistory = seconds
            totalSeconds += 1
            pendingMax = NaN
            pendingMs = 0
        }

        canvas.requestPaint()
    }

    function bars() {
        if (windowSeconds <= 0)
            return history

        const part = Math.max(1, Math.round(windowSeconds / samples))
        const first = totalSeconds - longHistory.length
        const lastPart = Math.floor((totalSeconds - 1) / part)
        const result = []

        for (let bar = lastPart - samples + 1; bar <= lastPart; ++bar) {
            let max = NaN

            for (let second = bar * part; second < (bar + 1) * part; ++second) {
                const index = second - first
                if (index >= 0 && index < longHistory.length && !isNaN(longHistory[index]))
                    max = isNaN(max) ? longHistory[index] : Math.max(max, longHistory[index])
            }

            result.push(max)
        }

        return result
    }

    onWindowSecondsChanged: canvas.requestPaint()
    onWarningChanged:       canvas.requestPaint()
    onCriticalChanged:      canvas.requestPaint()
    onMinimumChanged:       canvas.requestPaint()
    onMaximumChanged:       canvas.requestPaint()
    onSeriesColorChanged:   canvas.requestPaint()

    Connections {
        target: theme
        function onChanged() { canvas.requestPaint() }
    }

    implicitWidth: 110
    implicitHeight: twoLines ? 126 : 108

    radius: theme.radius
    color: theme.chartBackground
    border.width: 1
    border.color: currentLevel === "critical" ? Qt.rgba(theme.danger.r, theme.danger.g, theme.danger.b, 0.65)
                : currentLevel === "warning"  ? Qt.rgba(theme.warning.r, theme.warning.g, theme.warning.b, 0.5)
                : hover.hovered ? Qt.rgba(activeColor.r, activeColor.g, activeColor.b, 0.45)
                : theme.groupBorder

    // Header: metric name + bold value
    Item {
        id: header

        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.topMargin: 7
        anchors.leftMargin: 9
        anchors.rightMargin: 9
        height: chart.twoLines ? stackedHeader.implicitHeight : inlineHeader.implicitHeight

        Column {
            id: stackedHeader

            anchors.left: parent.left
            anchors.right: parent.right
            visible: chart.twoLines
            spacing: 1

            RowLayout {
                width: parent.width
                spacing: 5

                Rectangle {
                    implicitWidth: 7
                    implicitHeight: 7
                    radius: 3.5
                    color: chart.activeColor
                }

                Text {
                    Layout.fillWidth: true
                    elide: Text.ElideRight
                    text: chart.metricName
                    font.pixelSize: Math.max(10, theme.fontPixelSize - 2)
                    color: theme.subtext
                }
            }

            Text {
                width: parent.width
                elide: Text.ElideRight
                text: chart.metricValueWithUnit
                font.pixelSize: theme.fontPixelSize + 3
                font.bold: true
                color: chart.currentLevel === "normal" ? theme.text : chart.activeColor
            }
        }

        RowLayout {
            id: inlineHeader

            anchors.left: parent.left
            anchors.right: parent.right
            visible: !chart.twoLines
            spacing: 5

            Rectangle {
                implicitWidth: 7
                implicitHeight: 7
                radius: 3.5
                color: chart.activeColor
            }

            Text {
                Layout.fillWidth: true
                elide: Text.ElideRight
                text: chart.metricName
                font.pixelSize: Math.max(11, theme.fontPixelSize - 1)
                color: theme.subtext
            }

            Text {
                text: chart.metricValueWithUnit
                font.pixelSize: theme.fontPixelSize
                font.bold: true
                color: chart.currentLevel === "normal" ? theme.text : chart.activeColor
            }
        }
    }

    Canvas {
        id: canvas

        anchors.top: header.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.topMargin: 4
        anchors.leftMargin: 6
        anchors.rightMargin: 7
        anchors.bottomMargin: 5

        antialiasing: true
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()

        function rgbaStr(c, a) {
            return "rgba(" + Math.round(c.r * 255) + "," + Math.round(c.g * 255) + "," + Math.round(c.b * 255) + "," + a + ")"
        }

        onPaint: {
            const ctx = getContext("2d")
            const range = Math.max(chart.maximum - chart.minimum, 1)

            ctx.clearRect(0, 0, width, height)
            if (width <= 8 || height <= 16)
                return

            const decimals = chart.maximum - chart.minimum < 4 ? 1 : 0
            const yTicks = [
                chart.maximum.toFixed(decimals),
                ((chart.maximum + chart.minimum) / 2).toFixed(decimals),
                chart.minimum.toFixed(decimals)
            ]

            ctx.font = "9px sans-serif"
            ctx.fillStyle = rgbaStr(theme.chartAxisText, 1.0)

            let labelWidth = 0
            for (const txt of yTicks)
                labelWidth = Math.max(labelWidth, ctx.measureText(txt).width)

            const left = Math.ceil(labelWidth) + 5
            const top = 5
            const bottom = height - 12
            const plotW = Math.max(width - left - 2, 1)
            const plotH = Math.max(bottom - top, 1)

            // Y axis labels (top, mid, bottom)
            ctx.textAlign = "right"
            ctx.textBaseline = "middle"
            for (let i = 0; i < 3; ++i)
                ctx.fillText(yTicks[i], left - 4, top + plotH * i / 2)

            // Subtle horizontal gridlines
            ctx.strokeStyle = rgbaStr(theme.chartGrid, 0.85)
            ctx.lineWidth = 1
            ctx.beginPath()
            for (let i = 0; i <= 2; ++i) {
                const y = Math.round(top + plotH * i / 2) + 0.5
                ctx.moveTo(left, y)
                ctx.lineTo(left + plotW, y)
            }
            ctx.stroke()

            // Optional warning threshold hairline
            if (!isNaN(chart.warning) && chart.warning > chart.minimum && chart.warning < chart.maximum) {
                const wy = Math.round(top + plotH * (1 - (chart.warning - chart.minimum) / range)) + 0.5
                ctx.save()
                ctx.strokeStyle = rgbaStr(theme.warning, 0.35)
                ctx.setLineDash([3, 3])
                ctx.beginPath()
                ctx.moveTo(left, wy)
                ctx.lineTo(left + plotW, wy)
                ctx.stroke()
                ctx.restore()
            }

            // Time labels
            ctx.fillStyle = rgbaStr(theme.chartAxisText, 0.9)
            ctx.textBaseline = "top"
            ctx.textAlign = "left"
            ctx.fillText(chart.windowSeconds > 0 ? "-" + Math.round(chart.windowSeconds / 60) + "m"
                                                 : "-" + Math.round(chart.samples * chart.sampleInterval / 1000) + "s", left, bottom + 2)
            ctx.textAlign = "right"
            ctx.fillText("now", left + plotW, bottom + 2)

            // Plot smooth polyline + vertical gradient fill
            const data = chart.bars()
            if (data.length === 0)
                return

            const stepX = chart.samples > 1 ? plotW / (chart.samples - 1) : plotW
            const offset = chart.samples - data.length
            const strokeCol = chart.activeColor

            const toX = idx => left + (offset + idx) * stepX
            const toY = val => {
                const norm = Math.max(0, Math.min(1, (val - chart.minimum) / range))
                return top + plotH * (1 - norm)
            }

            const grad = ctx.createLinearGradient(0, top, 0, bottom)
            grad.addColorStop(0.0, rgbaStr(strokeCol, theme.dark ? 0.34 : 0.25))
            grad.addColorStop(1.0, rgbaStr(strokeCol, 0.01))

            // Draw contiguous segments separated by NaN gaps
            let segStart = -1
            let lastPt = null

            const flushSegment = (startIdx, endIdx) => {
                if (endIdx < startIdx)
                    return

                // Area fill
                ctx.beginPath()
                ctx.moveTo(toX(startIdx), bottom)
                for (let j = startIdx; j <= endIdx; ++j)
                    ctx.lineTo(toX(j), toY(data[j]))
                ctx.lineTo(toX(endIdx), bottom)
                ctx.closePath()
                ctx.fillStyle = grad
                ctx.fill()

                // Crisp antialiased curve stroke
                ctx.beginPath()
                for (let j = startIdx; j <= endIdx; ++j) {
                    const px = toX(j)
                    const py = toY(data[j])
                    if (j === startIdx) ctx.moveTo(px, py)
                    else                ctx.lineTo(px, py)
                }
                ctx.strokeStyle = rgbaStr(strokeCol, 1.0)
                ctx.lineWidth = 1.75
                ctx.lineJoin = "round"
                ctx.lineCap = "round"
                ctx.stroke()

                lastPt = { x: toX(endIdx), y: toY(data[endIdx]) }
            }

            for (let i = 0; i < data.length; ++i) {
                if (isNaN(data[i])) {
                    if (segStart >= 0) {
                        flushSegment(segStart, i - 1)
                        segStart = -1
                    }
                } else if (segStart < 0) {
                    segStart = i
                }
            }
            if (segStart >= 0)
                flushSegment(segStart, data.length - 1)

            // Live glow dot at latest sample
            if (lastPt !== null) {
                ctx.beginPath()
                ctx.arc(lastPt.x, lastPt.y, 4.5, 0, Math.PI * 2)
                ctx.fillStyle = rgbaStr(strokeCol, 0.28)
                ctx.fill()

                ctx.beginPath()
                ctx.arc(lastPt.x, lastPt.y, 2.3, 0, Math.PI * 2)
                ctx.fillStyle = rgbaStr(strokeCol, 1.0)
                ctx.fill()
            }
        }
    }

    HoverHandler {
        id: hover
    }

    ThemedToolTip {
        visible: hover.hovered && text.length > 0
        text: chart.tooltip
    }
}
