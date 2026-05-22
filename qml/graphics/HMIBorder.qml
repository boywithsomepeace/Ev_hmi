import QtQuick

Item {
    id: root
    property bool active: false
    property real bootProgress: 1.0

    implicitWidth: QMUIDesign.widthTarget
    implicitHeight: QMUIDesign.heightTarget

    onActiveChanged: canvas.requestPaint()

    Canvas {
        id: canvas
        anchors.fill: parent
        antialiasing: true
        renderTarget: Canvas.FramebufferObject

        onPaint: {
            var ctx = canvas.getContext("2d");
            ctx.reset();

            var w = width;
            var h = height;

            ctx.lineWidth = 1.5;
            ctx.strokeStyle = root.active ? QMUIDesign.colorBorderActive : QMUIDesign.colorBorderMuted;

            ctx.beginPath();
            ctx.moveTo(w * 0.05, h * 0.40);
            ctx.lineTo(w * 0.12, h * 0.15);
            ctx.lineTo(w * 0.35, h * 0.15);
            ctx.lineTo(w * 0.42, h * 0.22);

            ctx.lineTo(w * 0.58, h * 0.22);
            ctx.lineTo(w * 0.65, h * 0.15);
            ctx.lineTo(w * 0.88, h * 0.15);
            ctx.lineTo(w * 0.95, h * 0.40);

            ctx.lineTo(w * 0.88, h * 0.82);
            ctx.lineTo(w * 0.12, h * 0.82);
            ctx.closePath();
            ctx.stroke();
        }
    }
}