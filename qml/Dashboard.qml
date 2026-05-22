import QtQuick
import "Theme"
import "components"
import "graphics"

Rectangle {
    id: dashboardRoot
    width: QMUIDesign.widthTarget
    height: QMUIDesign.heightTarget
    color: QMUIDesign.colorBg

    property real vehicleSpeed: 0.0
    property real targetSpeed: 100.0
    property real currentSoC: 1.00
    property string activeGear: "n"
    property real bootSequenceProgress: 0.0

    HMIBorder {
        id: outerFrame
        anchors.fill: parent
        active: dashboardRoot.bootSequenceProgress > 0.9
        bootProgress: dashboardRoot.bootSequenceProgress
    }

    TopStatusBar {
        id: statusBar
        anchors.top: parent.top
        anchors.topMargin: 20
        anchors.horizontalCenter: parent.horizontalCenter
        opacity: dashboardRoot.bootSequenceProgress
    }

    SpeedLines {
        id: leftSpeedLines
        anchors.left: parent.left
        anchors.leftMargin: 110
        anchors.verticalCenter: parent.verticalCenter
        currentSpeedRatio: dashboardRoot.vehicleSpeed / 180.0
        bootAnimOffset: 1.0 - dashboardRoot.bootSequenceProgress
    }

    Speedometer {
        id: primarySpeedGage
        anchors.centerIn: parent
        speed: dashboardRoot.vehicleSpeed
        opacity: dashboardRoot.bootSequenceProgress
    }

    SpeedLines {
        id: rightSpeedLines
        anchors.right: parent.right
        anchors.rightMargin: 110
        anchors.verticalCenter: parent.verticalCenter
        currentSpeedRatio: dashboardRoot.vehicleSpeed / 180.0
        bootAnimOffset: 1.0 - dashboardRoot.bootSequenceProgress
        transform: Scale { xScale: -1; origin.x: rightSpeedLines.width / 2 }
    }

    Row {
        id: targetSpeedIndicator
        anchors.bottom: systemGearInterface.top
        anchors.bottomMargin: 6
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: 6
        opacity: dashboardRoot.bootSequenceProgress

        Text { text: "⚙️"; font.pixelSize: 11; color: QMUIDesign.colorBorderActive }
        Text {
            text: "100 km/h"
            font.family: QMUIDesign.fontUi
            font.pixelSize: 13
            color: QMUIDesign.colorBorderActive
        }
    }

    GearSelector {
        id: systemGearInterface
        anchors.bottom: energyBarContainer.top
        anchors.bottomMargin: 32
        anchors.horizontalCenter: parent.horizontalCenter
        activeGear: dashboardRoot.activeGear
        opacity: dashboardRoot.bootSequenceProgress
    }

    TelemetryCard {
        id: rangeCard
        label: "Rest."
        value: "465"
        unit: "km"
        valueColor: QMUIDesign.colorAccentNeon
        anchors.top: systemGearInterface.bottom
        anchors.topMargin: -4
        anchors.horizontalCenter: parent.horizontalCenter
        opacity: dashboardRoot.bootSequenceProgress
    }

    TelemetryCard {
        id: avgEnergyCard
        label: "Avg."
        value: "11.3"
        unit: "w/km"
        anchors.left: parent.left
        anchors.leftMargin: 235
        anchors.bottom: energyBarContainer.top
        anchors.bottomMargin: 14
        opacity: dashboardRoot.bootSequenceProgress
    }

    TelemetryCard {
        id: odometerCard
        label: "ODO."
        value: "6666.6"
        unit: "km"
        anchors.right: parent.right
        anchors.rightMargin: 115
        anchors.bottom: energyBarContainer.top
        anchors.bottomMargin: 14
        opacity: dashboardRoot.bootSequenceProgress
    }

    Item {
        id: energyBarContainer
        width: 450
        height: 30
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 15
        anchors.horizontalCenter: parent.horizontalCenter
        opacity: dashboardRoot.bootSequenceProgress

        Text {
            text: "E"
            font.family: QMUIDesign.fontUi
            font.pixelSize: 11
            color: QMUIDesign.colorTextMuted
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
        }

        BatteryBar {
            soc: dashboardRoot.currentSoC
            anchors.centerIn: parent
        }

        Text {
            text: "100%"
            font.family: QMUIDesign.fontDisplay
            font.pixelSize: 11
            color: QMUIDesign.colorAccentNeon
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
        }
    }

    SequentialAnimation {
        id: coreBootAndDriveEngine
        running: true

        NumberAnimation {
            target: dashboardRoot
            property: "bootSequenceProgress"
            from: 0.0
            to: 1.0
            duration: QMUIDesign.animDurationBoot
            easing.type: QMUIDesign.easeOutQuint
        }

        PauseAnimation { duration: 400 }

        ParallelAnimation {
            NumberAnimation { target: dashboardRoot; property: "vehicleSpeed"; from: 0.0; to: 100.0; duration: 2500; easing.type: QMUIDesign.easeOutCubic }
            PropertyAction { target: dashboardRoot; property: "activeGear"; value: "d" }
        }

        PauseAnimation { duration: 1000 }

        ParallelAnimation {
            NumberAnimation { target: dashboardRoot; property: "vehicleSpeed"; from: 100.0; to: 0.0; duration: 1800; easing.type: QMUIDesign.easeOutCubic }
            PropertyAction { target: dashboardRoot; property: "activeGear"; value: "p" }
        }
    }
}