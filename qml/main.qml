import QtQuick

import "components"
import "graphics"
import "Theme"

Window {
    width: QMUIDesign.widthTarget
    height: QMUIDesign.heightTarget
    visible: true
    title: "Production EV Telemetry Diagnostics HMI"
    color: QMUIDesign.colorBg

    Dashboard {
        anchors.fill: parent
    }
}