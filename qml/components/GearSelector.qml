import QtQuick
import "../Theme"

Item {
    id: root
    property string activeGear: "N"

    width: 180
    height: 30

    Row {
        anchors.centerIn: parent
        spacing: 16

        Repeater {
            model: ["S", "D", "N", "P", "R"]
            Text {
                text: modelData
                font.family: QMUIDesign.fontUi
                font.pixelSize: modelData === root.activeGear.toUpperCase() ? 20 : 14
                font.bold: modelData === root.activeGear.toUpperCase()
                color: modelData === root.activeGear.toUpperCase() ? QMUIDesign.colorTextPrimary : QMUIDesign.colorTextMuted
                opacity: modelData === root.activeGear.toUpperCase() ? 1.0 : 0.4

                Behavior on font.pixelSize { NumberAnimation { duration: 150 } }
                Behavior on opacity { NumberAnimation { duration: 150 } }
            }
        }
    }
}