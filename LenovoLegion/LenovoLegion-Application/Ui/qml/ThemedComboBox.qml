// SPDX-License-Identifier: GPL-2.0
// Fluent combo box with crisp hairline border and sleek dropdown menu
import QtQuick
import QtQuick.Controls

ComboBox {
    id: combo

    hoverEnabled: true
    leftPadding: 10
    rightPadding: 28

    delegate: ItemDelegate {
        id: item

        width: ListView.view ? ListView.view.width : combo.width
        implicitHeight: 32
        hoverEnabled: true
        leftPadding: 10
        rightPadding: 10

        text: combo.textRole.length > 0 ? modelData[combo.textRole] : modelData
        highlighted: combo.highlightedIndex === index

        ThemedToolTip {
            visible: item.hovered && text.length > 0
            delay: 450
            text: typeof modelData === "object" && modelData !== null && modelData.tooltip !== undefined ? modelData.tooltip : ""
        }

        readonly property string badge: typeof modelData === "object" && modelData !== null && modelData.badge !== undefined ? modelData.badge : ""

        contentItem: Item {
            implicitHeight: label.implicitHeight

            Text {
                id: label

                anchors.left: parent.left
                anchors.leftMargin: 4
                anchors.right: badgeItem.visible ? badgeItem.left : parent.right
                anchors.rightMargin: badgeItem.visible ? 8 : 0
                anchors.verticalCenter: parent.verticalCenter
                text: item.text
                font.bold: item.highlighted
                font.pixelSize: theme.fontPixelSize
                color: item.highlighted ? theme.text
                     : item.hovered ? theme.itemHoverText : theme.text
                opacity: item.badge.length > 0 && !item.highlighted ? 0.6 : 1
                verticalAlignment: Text.AlignVCenter
                elide: Text.ElideRight
            }

            Rectangle {
                id: badgeItem

                visible: item.badge.length > 0
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                implicitWidth: badgeText.implicitWidth + 12
                implicitHeight: badgeText.implicitHeight + 4
                radius: height / 2
                color: "transparent"
                border.width: 1
                border.color: theme.warning

                Text {
                    id: badgeText

                    anchors.centerIn: parent
                    text: item.badge
                    font.pixelSize: theme.fontPixelSize - 2
                    color: theme.warning
                }
            }
        }

        background: Rectangle {
            radius: theme.inputRadius
            color: item.highlighted ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.18)
                 : item.hovered ? theme.itemHoverBackground : "transparent"

            // WinUI3 left selection pill indicator
            Rectangle {
                visible: item.highlighted
                x: 2
                anchors.verticalCenter: parent.verticalCenter
                width: 3
                height: parent.height - 12
                radius: 1.5
                color: theme.accent
            }
        }
    }

    contentItem: Text {
        leftPadding: 0
        rightPadding: 0
        text: combo.displayText
        font.pixelSize: theme.fontPixelSize
        color: combo.enabled ? theme.text : theme.disabledText
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    indicator: Text {
        x: combo.width - width - 10
        y: combo.topPadding + (combo.availableHeight - height) / 2
        text: "▾"
        font.pixelSize: 11
        color: combo.enabled ? theme.subtext : theme.disabledText
    }

    property int maxPopupHeight: 360

    popup: Popup {
        y: combo.height + 4
        width: combo.width
        padding: 4
        margins: 8
        implicitHeight: Math.min(contentItem.implicitHeight + topPadding + bottomPadding, combo.maxPopupHeight)

        contentItem: ListView {
            clip: true
            spacing: 2
            implicitHeight: contentHeight
            model: combo.popup.visible ? combo.delegateModel : null
            currentIndex: combo.highlightedIndex
            boundsBehavior: Flickable.StopAtBounds
            highlightMoveDuration: 0

            ScrollBar.vertical: ThemedScrollBar {
                policy: parent.contentHeight > parent.height ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff
            }
        }

        background: Rectangle {
            color: theme.popupBackground
            radius: theme.radius
            border.width: 1
            border.color: theme.groupBorder
        }
    }

    background: Rectangle {
        implicitWidth: 140
        implicitHeight: 32

        radius: theme.inputRadius
        color: !combo.enabled ? theme.inputDisabledBackground
             : combo.hovered || combo.popup.visible ? theme.cardHover : theme.base
        border.width: 1
        border.color: !combo.enabled ? theme.inputDisabledBorder
                    : (combo.popup.visible || combo.visualFocus) ? theme.accent
                    : combo.hovered ? Qt.rgba(theme.accent.r, theme.accent.g, theme.accent.b, 0.55) : theme.groupBorder
    }
}
