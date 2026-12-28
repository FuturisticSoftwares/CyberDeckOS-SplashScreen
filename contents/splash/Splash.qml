import QtQuick 2.15

// CyberDeckOS PROFESSIONAL v2.5.0 (CyberShield Apex) — Animated Holographic KDE Plasma Splash Screen
Rectangle {
    id: root
    color: "#020612"
    property int stage: 0

    property var stageLabels: [
        "[1/6] VERIFYING HARDENED KERNEL & SHA-256 INTEGRITY SEAL...",
        "[2/6] INITIALIZING VIRTUALBOX / GPU HYPER-TURBO COMPOSITOR...",
        "[3/6] MOUNTING ZERO-LEAK TOR SHIELD, WIREGUARD & PROXYCHAINS...",
        "[4/6] LOADING CYBERSHIELD ANTI-DDOS & CYBERTRACE OSINT DECK...",
        "[5/6] SYNCING CYBERCONKY v3.5.2 & OFFICIAL CYBERDECKOS THEME...",
        "[6/6] CYBERDECK OS v2.5.0 CYBERSHIELD APEX — READY FOR OPERATOR"
    ]

    // Subtle 4K Cryo Earth backdrop
    Image {
        anchors.fill: parent
        source: "/usr/share/backgrounds/cyberdeckos/cyberdeck-cryo-earth.jpg"
        fillMode: Image.PreserveAspectCrop
        opacity: 0.24
        asynchronous: true
    }

    // Dual holographic cyan scanline sweep
    Rectangle {
        id: scanline
        width: root.width
        height: 2
        color: "#38ecff"
        opacity: 0.28
        y: 0
        NumberAnimation on y {
            from: 0
            to: root.height
            duration: 2400
            loops: Animation.Infinite
        }
    }

    Item {
        anchors.centerIn: parent
        width: 560
        height: 400

        // Rotating outer Cryo-Cyan + Emerald orbital HUD ring
        Canvas {
            id: outerRing
            width: 210
            height: 210
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#38ecff";
                ctx.lineWidth = 3.2;
                ctx.beginPath();
                ctx.arc(cx, cy, 92, 0.15, Math.PI * 1.45);
                ctx.stroke();

                ctx.strokeStyle = "#6aff9c";
                ctx.lineWidth = 2.4;
                ctx.beginPath();
                ctx.arc(cx, cy, 74, Math.PI * 0.65, Math.PI * 1.9);
                ctx.stroke();

                ctx.strokeStyle = "rgba(56, 236, 255, 0.28)";
                ctx.lineWidth = 1.4;
                ctx.beginPath();
                ctx.arc(cx, cy, 56, 0, Math.PI * 2);
                ctx.stroke();
            }
            RotationAnimation on rotation {
                from: 0
                to: 360
                duration: 3600
                loops: Animation.Infinite
            }
        }

        // Counter-rotating inner dashed telemetry ring
        Canvas {
            id: innerRing
            width: 140
            height: 140
            anchors.centerIn: outerRing
            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#9b5cff";
                ctx.lineWidth = 2.0;
                for (var i = 0; i < 6; i++) {
                    ctx.beginPath();
                    ctx.arc(cx, cy, 62, i * Math.PI / 3, i * Math.PI / 3 + 0.55);
                    ctx.stroke();
                }
            }
            RotationAnimation on rotation {
                from: 360
                to: 0
                duration: 2800
                loops: Animation.Infinite
            }
        }

        // Official CyberDeckOS Logo Center Medallion
        Rectangle {
            width: 82
            height: 82
            radius: 41
            color: "#051426"
            border.color: "#38ecff"
            border.width: 2
            anchors.centerIn: outerRing
            Image {
                anchors.centerIn: parent
                width: 60
                height: 60
                source: "/usr/share/pixmaps/cyberdeckos-logo.png"
                fillMode: Image.PreserveAspectFit
                smooth: true
            }
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { to: 1.08; duration: 800; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.96; duration: 800; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: titleTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: outerRing.bottom
            anchors.topMargin: 20
            text: "CYBERDECK OS"
            color: "#e8fbff"
            font.family: "JetBrains Mono"
            font.pixelSize: 32
            font.bold: true
            font.letterSpacing: 7
        }

        Text {
            id: subTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleTxt.bottom
            anchors.topMargin: 6
            text: "PROFESSIONAL v2.5.0 CYBERSHIELD APEX  //  FUTURISTICSOFTWARES.DEV"
            color: "#6aff9c"
            font.family: "JetBrains Mono"
            font.pixelSize: 11
            font.bold: true
            font.letterSpacing: 1.4
        }

        Rectangle {
            id: barTrack
            width: 400
            height: 6
            radius: 3
            color: "#091b2e"
            border.color: "#1b5678"
            border.width: 1
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: subTxt.bottom
            anchors.topMargin: 22
            Rectangle {
                height: parent.height
                radius: 3
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#38ecff" }
                    GradientStop { position: 1.0; color: "#6aff9c" }
                }
                width: Math.max(36, Math.min(parent.width, (Math.max(1, stage) / 6.0) * parent.width))
                Behavior on width { NumberAnimation { duration: 320; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barTrack.bottom
            anchors.topMargin: 11
            text: stageLabels[Math.max(0, Math.min(stageLabels.length - 1, stage))]
            color: "#8dd6f0"
            font.family: "JetBrains Mono"
            font.pixelSize: 10
            font.letterSpacing: 0.8
        }
    }
}
