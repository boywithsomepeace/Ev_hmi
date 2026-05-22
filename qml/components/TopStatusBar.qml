import QtQuick

Item {
    id: root
    width: 760
    height: 40

    Text {
        text: "05:21 PM"
        font.family: QMUIDesign.fontDisplay
        font.pixelSize: 14
        color: QMUIDesign.colorTextPrimary
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
    }

    Row {
        anchors.centerIn: parent
        spacing: 18
        anchors.horizontalCenterOffset: -8

        Text { text: "◀"; font.pixelSize: 15; color: QMUIDesign.colorAccentNeon; opacity: 1.0 }
        Text { text: "⺺"; font.family: QMUIDesign.fontUi; font.pixelSize: 18; color: QMUIDesign.colorAccentNeon; opacity: 0.8 }
        Text { text: "≡D"; font.family: QMUIDesign.fontUi; font.pixelSize: 18; color: QMUIDesign.colorAccentNeon; opacity: 0.8 }
        Text { text: "▶"; font.pixelSize: 15; color: QMUIDesign.colorAccentNeon; opacity: 0.1 }
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: 8

        Text { text: "☀️"; font.pixelSize: 14 }
        Text {
            text: "16-18°"
            font.family: QMUIDesign.fontUi
            font.pixelSize: 14
            color: QMUIDesign.colorTextPrimary
        }
    }
}