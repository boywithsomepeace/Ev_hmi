import QtQuick

Item {
    id: root
    property string label: ""
    property string value: ""
    property string unit: ""
    property color valueColor: "#FFFFFF"

    width: 180
    height: 25

    Row {
        anchors.verticalCenter: parent.verticalCenter
        spacing: 5

        Text {
            text: root.label
            font.family: QMUIDesign.fontUi
            font.pixelSize: 13
            color: QMUIDesign.colorTextMuted
        }

        Text {
            text: root.value
            font.family: QMUIDesign.fontDisplay
            font.pixelSize: 14
            font.bold: true
            color: root.valueColor
        }

        Text {
            text: root.unit
            font.family: QMUIDesign.fontUi
            font.pixelSize: 12
            color: QMUIDesign.colorTextMuted
        }
    }
}