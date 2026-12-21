import QtQuick 2.15

Rectangle {
    id: root
    color: "#030712"
    property int stage

    // Subtle animated holographic cyber scanline sweep
    Rectangle {
        id: scanline
        width: root.width
        height: 3
        color: "#38ecff"
        opacity: 0.25
        y: 0
        NumberAnimation on y {
            from: 0
            to: root.height
            duration: 2800
            loops: Animation.Infinite
        }
    }

    Item {
        anchors.centerIn: parent
        width: 460
        height: 360

        // Rotating outer Cryo-Cyan orbital HUD ring
        Canvas {
            id: outerRing
            width: 190
            height: 190
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#38ecff";
                ctx.lineWidth = 3;
                ctx.beginPath();
                ctx.arc(cx, cy, 82, 0.2, Math.PI * 1.45);
                ctx.stroke();

                ctx.strokeStyle = "#6aff9c";
                ctx.lineWidth = 2.5;
                ctx.beginPath();
                ctx.arc(cx, cy, 66, Math.PI * 0.6, Math.PI * 1.85);
                ctx.stroke();

                ctx.strokeStyle = "#174b68";
                ctx.lineWidth = 1.5;
                ctx.beginPath();
                ctx.arc(cx, cy, 48, 0, Math.PI * 2);
                ctx.stroke();
            }
            RotationAnimation on rotation {
                from: 0
                to: 360
                duration: 4200
                loops: Animation.Infinite
            }
        }

        // Counter-rotating inner core hex ring
        Rectangle {
            width: 52
            height: 52
            radius: 26
            color: "#071c2e"
            border.color: "#6aff9c"
            border.width: 2
            anchors.centerIn: outerRing
            Text {
                anchors.centerIn: parent
                text: "◈"
                color: "#38ecff"
                font.pixelSize: 26
                font.bold: true
            }
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { to: 1.12; duration: 750; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.94; duration: 750; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: titleTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: outerRing.bottom
            anchors.topMargin: 24
            text: "CYBERDECK OS"
            color: "#e6fbff"
            font.family: "JetBrains Mono"
            font.pixelSize: 30
            font.bold: true
            font.letterSpacing: 6
        }

        Text {
            id: subTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleTxt.bottom
            anchors.topMargin: 6
            text: "PROFESSIONAL v2.0 // FUTURISTICSOFTWARES • TEAM WHITE HAT"
            color: "#6aff9c"
            font.family: "JetBrains Mono"
            font.pixelSize: 11
            font.letterSpacing: 1.5
        }

        Rectangle {
            id: barTrack
            width: 340
            height: 6
            radius: 3
            color: "#0b1e33"
            border.color: "#1b4e6b"
            border.width: 1
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: subTxt.bottom
            anchors.topMargin: 22
            Rectangle {
                height: parent.height
                radius: 3
                color: "#38ecff"
                width: Math.max(24, Math.min(parent.width, (stage / 6.0) * parent.width))
                Behavior on width { NumberAnimation { duration: 350; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barTrack.bottom
            anchors.topMargin: 10
            text: "INITIALIZING CYBERDECK HUD, AUDIO, DRIVERS & TELEMETRY..."
            color: "#7ec2de"
            font.family: "JetBrains Mono"
            font.pixelSize: 10
            font.letterSpacing: 1
        }
    }
}
