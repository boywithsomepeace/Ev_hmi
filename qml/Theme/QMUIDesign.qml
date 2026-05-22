pragma Singleton
import QtQuick

QtObject {
    readonly property color colorBg: "#0A0A0B"
    readonly property color colorBorderMuted: "#3A281F"
    readonly property color colorBorderActive: "#9A6348"
    readonly property color colorAccentNeon: "#00FF66"
    readonly property color colorTextPrimary: "#FFFFFF"
    readonly property color colorTextMuted: "#666666"
    readonly property color colorWarning: "#FF3333"

    readonly property string fontDisplay: "Courier New"
    readonly property string fontUi: "Arial"

    readonly property int animDurationBoot: 1200
    readonly property int animDurationFast: 200
    readonly property int animDurationGauge: 350
    readonly property var easeOutQuint: Easing.OutQuint
    readonly property var easeOutCubic: Easing.OutCubic

    readonly property real widthTarget: 800
    readonly property real heightTarget: 480
}