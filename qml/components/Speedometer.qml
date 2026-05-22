import QtQuick
import "../Theme"

Item {
    id: root
    property real speed: 0.0

    width: 200
    height: 140

    Column {
        anchors.centerIn: parent
        spacing: -10

        Text {
            id: speedDigits
            text: Math.round(root.speed).toString().padStart(2, '0')
            font.family: QMUIDesign.fontDisplay
            font.pixelSize: 84
            font.bold: true
            color: QMUIDesign.colorTextPrimary
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Text {
            text: "km/h"
            font.family: QMUIDesign.fontUi
            font.pixelSize: 14
            color: QMUIDesign.colorTextMuted
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}