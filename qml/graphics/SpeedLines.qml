import QtQuick

Item {
    id: root
    property real currentSpeedRatio: 0.0
    property real bootAnimOffset: 0.0

    width: 260
    height: 120

    Row {
        id: chevronLayout
        anchors.centerIn: parent
        spacing: 6
        opacity: 1.0 - root.bootAnimOffset

        Repeater {
            model: 8
            Item {
                width: 8
                height: 60 + (index * 4)
                anchors.verticalCenter: parent.verticalCenter

                property real intensity: Math.max(0.1, Math.min(1.0, (root.currentSpeedRatio * 8) - index))

                Rectangle {
                    anchors.fill: parent
                    color: QMUIDesign.colorBorderActive
                    opacity: parent.intensity
                    transform: Rotation { angle: -25 }

                    gradient: Gradient {
                        GradientStop { position: 0.0; color: "#FFD2B2" }
                        GradientStop { position: 0.5; color: QMUIDesign.colorBorderActive }
                        GradientStop { position: 1.0; color: "#3A281F" }
                    }
                }
            }
        }
    }
}