import QtQuick

Item {
    width: 40; height: 40
    Rectangle {
        anchors.fill: parent
        color: "transparent"
        border.color: QMUIDesign.colorBorderMuted
        border.width: 1
        transform: Rotation { angle: 45 }
    }
}