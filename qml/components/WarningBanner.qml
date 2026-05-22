import QtQuick
import "../Theme"

Item {
    id: root
    property string alertText: "CRITICAL SYSTEM ALERT"
    width: 400; height: 35
    visible: false

    Rectangle {
        anchors.fill: parent
        color: QMUIDesign.colorWarning
        opacity: 0.15
        border.color: QMUIDesign.colorWarning
        border.width: 1
    }

    Text {
        anchors.centerIn: parent
        text: root.alertText
        color: QMUIDesign.colorWarning
        font.family: QMUIDesign.fontUi
        font.bold: true
        font.pixelSize: 12
    }
}