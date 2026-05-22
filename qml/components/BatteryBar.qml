import QtQuick
import "../Theme"

Item {
    id: root
    property real soc: 0.75

    width: 360
    height: 12

    Row {
        anchors.fill: parent
        spacing: 3

        Repeater {
            model: 40
            Rectangle {
                width: (parent.width - (39 * 3)) / 40
                height: parent.height

                property bool isActive: (index / 40.0) <= root.soc

                color: isActive ?
                       (root.soc < 0.20 ? QMUIDesign.colorWarning : QMUIDesign.colorAccentNeon) :
                       "#1A1A1F"

                opacity: isActive ? 1.0 : 0.4
                Behavior on opacity { NumberAnimation { duration: QMUIDesign.animDurationFast } }
            }
        }
    }
}