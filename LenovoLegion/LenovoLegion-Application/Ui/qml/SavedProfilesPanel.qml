// SPDX-License-Identifier: GPL-2.0
// Compact Fluent quick-switcher for saved profiles
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import LenovoLegion.Ui 1.0

Section {
    id: panel

    title: qsTr("Saved Profiles")
    font.pixelSize: theme.fontPixelSize

    source: DataSource {
        id: profiles
        dataType: "PROFILES"
    }

    readonly property var names: {
        const result = []
        for (let i = 0; i < profiles.count("profiles", profiles.revision); ++i)
            result.push(profiles.value("profiles[" + i + "].name", profiles.revision))
        return result
    }

    function description(index) {
        return index >= 0 ? (profiles.value("profiles[" + index + "].description", profiles.revision)) : ""
    }

    enabled: profiles.available
    Layout.minimumHeight: implicitHeight

    Label {
        Layout.fillWidth: true
        visible: profiles.available && panel.names.length === 0
        text: qsTr("No saved profiles yet — create one on the Profiles page.")
        color: theme.subtext
        font.pixelSize: theme.fontPixelSize - 1
        wrapMode: Text.Wrap
    }

    RowLayout {
        Layout.fillWidth: true
        visible: panel.names.length > 0
        spacing: 8

        ThemedComboBox {
            id: selection

            Layout.fillWidth: true
            model: panel.names
            onCountChanged: if (currentIndex < 0 && count > 0) currentIndex = 0
            onPressedChanged: if (pressed) profiles.reload()

            ThemedToolTip {
                visible: selection.hovered && text.length > 0
                delay: 450
                text: panel.description(selection.currentIndex)
            }
        }

        ThemedButton {
            primary: true
            text: qsTr("Load")
            enabled: selection.currentIndex >= 0
            onClicked: {
                const name = selection.currentText
                if (profiles.sendCommand({ "action": "LOAD", "name": name }))
                    profiles.reloadAllSources()
                selection.currentIndex = Math.max(0, panel.names.indexOf(name))
            }
        }
    }
}
