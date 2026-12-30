import QtQuick

// CyberDeckOS v3.4.0 — WhiteHatDev | FuturisticSoftwares
// Monochrome Hollywood Hacking Sci-Fi + Government-Tactical KDE Plasma 6 SplashScreen
// Pure WhiteHatDev | FuturisticSoftwares Branding — Official Mission, Operator Login Sequence & Classified Tactical HUD
Rectangle {
    id: root
    color: "#02060b"
    property int stage: 0
    property int tick: 0

    property var stageLabels: [
        "> Initiating Quantum Secure Boot... Authenticating System Identity [VERIFIED]",
        "> Loading Cyber-Forensic Kernel Modules & Engaging Multi-Layer Encryption...",
        "> Activating Neural Threat-Analysis Engine & Synchronizing Intel Feeds...",
        "> Clearance Level: OMEGA // Biometric Hash: MATCHED — Tactical HUD Synced",
        "> Dark-Ops Stealth Protocol: ACTIVE | Cyber Defense Grid: ONLINE",
        "SYSTEM STATUS: GREEN // Welcome, Operator. Protect the people. Protect the nation. Protect the grid."
    ]

    property var crawlLines: [
        "[ CyberDeckOS // WhiteHatDev | FuturisticSoftwares ]",
        "> Boot Sequence Engaged... Scanning Memory Blocks [OK]",
        "> Verifying Encryption Layers... [TRIPLE-LOCKED OK]",
        "> Establishing Government-Grade Security Protocols...",
        "$ cyber-spider --deep --tls13 https://futuristicsoftwares.dev",
        "[PASS] 312/312 Routes Verified • Zero Exposed Secrets [A+]",
        "> Analyst Clearance Verified... ACCESS GRANTED █"
    ]
    property var netLines: [
        "CLASSIFIED // COUNTER-INTRUSION MATRIX & THREAT GRID",
        "> Tactical Grid Alignment... COMPLETE | Dark-Ops Cloak: ENGAGED",
        "> Monitoring DarkNet Channels... ACTIVE | Threat Level: Nominal",
        "> Forensic Workspace Integrity... STABLE | Intel Sync: COMPLETE",
        "> Reality is analog. Threats are digital. Defense is CyberDeckOS.",
        "> Every byte tells a story. Every artifact reveals the truth. █"
    ]
    property var sysLines: [
        "OPERATOR LOGIN // CLEARANCE LEVEL OMEGA",
        "> Establishing Secure Operator Channel... [OK]",
        "> Biometric Hash: MATCHED | Encryption Handshake: OK",
        "> Neural Threat-Analysis Engine: ONLINE",
        "> Military Tactical HUD: SYNCHRONIZED",
        "> KWin EGL + BFQ I/O + GameMode + 35 Tools READY",
        "> ACCESS GRANTED — System Status: GREEN [100%] █"
    ]
    property var missionLines: [
        "MISSION // WhiteHatDev | FuturisticSoftwares",
        "Built for cybersecurity specialists, digital-forensics teams,",
        "and investigative analysts in high-security environments.",
        "Protecting citizens, critical national systems & government",
        "agencies from scammers, hackers, fraudsters & threat groups. █"
    ]

    Timer {
        interval: 120
        running: true
        repeat: true
        onTriggered: {
            root.tick += 1;
            bgCanvas.requestPaint();
            gaugeCanvas.requestPaint();
            waveCanvas.requestPaint();
        }
    }

    // Subtle Animated Steel-Cyan Hairline Grid
    Canvas {
        id: bgCanvas
        anchors.fill: parent
        renderStrategy: Canvas.Cooperative
        onPaint: {
            var ctx = getContext("2d");
            var w = width, h = height;
            ctx.clearRect(0, 0, w, h);
            var cell = 88;
            var ox = (root.tick * 2) % cell;
            var oy = (root.tick * 1) % cell;
            ctx.strokeStyle = "rgba(78, 194, 218, 0.036)";
            ctx.lineWidth = 1;
            for (var x = ox; x < w; x += cell) { ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, h); ctx.stroke(); }
            for (var y = oy; y < h; y += cell) { ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(w, y); ctx.stroke(); }
            ctx.fillStyle = "rgba(216, 238, 245, 0.10)";
            for (var ix = ox; ix < w; ix += cell) {
                for (var iy = oy; iy < h; iy += cell) { ctx.fillRect(ix - 1, iy - 1, 2, 2); }
            }
        }
    }

    // Thin monochrome scanbeam
    Rectangle {
        width: root.width; height: 2; color: "#4ec2da"; opacity: 0.25; y: 0
        NumberAnimation on y { from: 0; to: root.height; duration: 2400; loops: Animation.Infinite }
    }

    // Center Monochrome Military Targeting Reticle + Official Emblem
    Item {
        anchors.centerIn: parent
        width: 520; height: 420; z: 10

        Canvas {
            id: radarCore
            width: 240; height: 240
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#4ec2da"; ctx.lineWidth = 2.5;
                ctx.beginPath(); ctx.arc(cx, cy, 108, 0.15, Math.PI * 0.92); ctx.stroke();
                ctx.beginPath(); ctx.arc(cx, cy, 108, Math.PI + 0.15, Math.PI * 1.92); ctx.stroke();
                for (var d = 0; d < 360; d += 10) {
                    var a = d * Math.PI / 180;
                    ctx.strokeStyle = (d % 90 === 0) ? "#e04444" : "rgba(78,194,218,0.45)";
                    ctx.lineWidth = (d % 30 === 0) ? 2 : 1;
                    var r0 = (d % 30 === 0) ? 92 : 98;
                    ctx.beginPath();
                    ctx.moveTo(cx + Math.cos(a) * r0, cy + Math.sin(a) * r0);
                    ctx.lineTo(cx + Math.cos(a) * 103, cy + Math.sin(a) * 103);
                    ctx.stroke();
                }
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 4800; loops: Animation.Infinite }
        }

        Canvas {
            width: 176; height: 176
            anchors.centerIn: radarCore
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#d8eef5"; ctx.lineWidth = 1.8;
                ctx.beginPath(); ctx.arc(cx, cy, 78, 0.5, 2.3); ctx.stroke();
                ctx.beginPath(); ctx.arc(cx, cy, 78, 3.6, 5.4); ctx.stroke();
                ctx.strokeStyle = "#e04444"; ctx.lineWidth = 2.6;
                ctx.beginPath(); ctx.arc(cx, cy, 78, 2.6, 3.2); ctx.stroke();
                ctx.beginPath(); ctx.arc(cx, cy, 78, 5.7, 6.2); ctx.stroke();
            }
            RotationAnimation on rotation { from: 360; to: 0; duration: 3100; loops: Animation.Infinite }
        }

        Rectangle {
            width: 78; height: 78; radius: 39
            color: "#040d16"; border.color: "#4ec2da"; border.width: 2
            anchors.centerIn: radarCore
            Image {
                anchors.centerIn: parent; width: 56; height: 56
                source: "/usr/share/pixmaps/cyberdeckos-logo.png"
                fillMode: Image.PreserveAspectFit; smooth: true
            }
        }

        Text {
            id: tMain
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: radarCore.bottom; anchors.topMargin: 10
            text: "CYBERDECK OS v3.4.0"
            color: "#d8eef5"
            font.family: "JetBrains Mono"; font.pixelSize: 22; font.bold: true; font.letterSpacing: 3
        }
        Text {
            id: tSub
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: tMain.bottom; anchors.topMargin: 4
            text: "WHITEHATDEV  |  FUTURISTICSOFTWARES"
            color: "#4ec2da"
            font.family: "JetBrains Mono"; font.pixelSize: 11; font.bold: true; font.letterSpacing: 2
        }
        Text {
            id: tDirective
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: tSub.bottom; anchors.topMargin: 4
            text: "PROTECT THE PEOPLE  •  PROTECT THE NATION  •  PROTECT THE GRID"
            color: "#76e0c6"
            font.family: "JetBrains Mono"; font.pixelSize: 9; font.bold: true
        }
        Rectangle {
            id: barT
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: tDirective.bottom; anchors.topMargin: 10
            width: 390; height: 8; color: "#050f18"; border.color: "#287084"; border.width: 1
            Rectangle {
                height: 6; y: 1; x: 1
                width: Math.max(20, 388 * Math.min(1.0, Math.max(0.16, (root.stage + 1) / 6.0)))
                color: "#4ec2da"
                Behavior on width { NumberAnimation { duration: 260; easing.type: Easing.OutCubic } }
            }
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barT.bottom; anchors.topMargin: 8
            width: 500; horizontalAlignment: Text.AlignHCenter; elide: Text.ElideRight
            text: stageLabels[Math.min(stageLabels.length - 1, Math.max(0, root.stage))]
            color: "#84a8b6"
            font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: true
        }
    }

    // HERO 1 (HUGE Top-Left Quantum Secure Boot & Surface Crawler)
    Rectangle {
        x: Math.round(root.width * 0.015); y: Math.round(root.height * 0.024)
        width: Math.min(680, Math.round(root.width * 0.365))
        height: Math.min(340, Math.round(root.height * 0.33))
        color: "#ea03090f"; border.color: "#4ec2da"; border.width: 1; z: 20
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 80 } NumberAnimation { to: 0.96; duration: 320 } }
        Rectangle { width: parent.width; height: 26; color: "#0a202e"; border.color: "#4ec2da"; border.width: 1
            Text { x: 10; y: 6; text: "HUD-01 // QUANTUM BOOT & SURFACE CRAWLER :: WHITEHATDEV"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 11; font.bold: true }
        }
        Column {
            x: 12; y: 34; width: parent.width - 24; spacing: 5
            Repeater {
                model: 7
                Text {
                    width: parent.width; elide: Text.ElideRight
                    property int li: (index + Math.floor(root.tick / 5)) % root.crawlLines.length
                    text: root.crawlLines[li]
                    color: index === 0 ? "#4ec2da" : (index === 6 ? "#76e0c6" : "#b8d6e0")
                    font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: (index === 0 || index === 6)
                }
            }
        }
    }

    // OVERLAPPING SMALL FLOATING MISSION BRIEFING DRAWER A
    Rectangle {
        x: Math.round(root.width * 0.21); y: Math.round(root.height * 0.31)
        width: Math.min(350, Math.round(root.width * 0.20))
        height: 148
        color: "#f2030a12"; border.color: "#4ec2da"; border.width: 1; z: 34
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 360 } NumberAnimation { to: 0.97; duration: 300 } }
        Rectangle { width: parent.width; height: 22; color: "#0c2838"; border.color: "#4ec2da"; border.width: 1
            Text { x: 8; y: 4; text: "MISSION.BRIEFING // WhiteHatDev"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: true }
        }
        Column {
            x: 10; y: 30; width: parent.width - 20; spacing: 6
            Repeater {
                model: ["FORENSIC VAULT", "ENCRYPTION", "THREAT-INTEL"]
                Row {
                    spacing: 8
                    Text { text: modelData; width: 96; color: "#84a8b6"; font.family: "JetBrains Mono"; font.pixelSize: 9; font.bold: true }
                    Rectangle { width: 164; height: 8; y: 2; color: "#050f18"; border.color: "#287084"; border.width: 1
                        Rectangle { height: 6; y: 1; x: 1; width: Math.min(162, 40 + ((root.tick * 9 + index * 37) % 122)); color: "#4ec2da" }
                    }
                }
            }
            Canvas {
                id: waveCanvas
                width: parent.width; height: 42
                onPaint: {
                    var ctx = getContext("2d"); ctx.clearRect(0, 0, width, height);
                    ctx.strokeStyle = "#4ec2da"; ctx.lineWidth = 1.6;
                    ctx.beginPath();
                    for (var x = 0; x < width; x += 4) {
                        var y = height / 2 + Math.sin(x / 12 + root.tick * 0.35) * Math.cos(x / 27) * (height * 0.38);
                        if (x === 0) ctx.moveTo(x, y); else ctx.lineTo(x, y);
                    }
                    ctx.stroke();
                }
            }
        }
    }

    // HERO 2 (HUGE Bottom-Left Classified Tactical Defense Matrix)
    Rectangle {
        x: Math.round(root.width * 0.015); y: Math.round(root.height * 0.65)
        width: Math.min(660, Math.round(root.width * 0.355))
        height: Math.min(315, Math.round(root.height * 0.32))
        color: "#ea03090f"; border.color: "#4ec2da"; border.width: 1; z: 22
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 540 } NumberAnimation { to: 0.96; duration: 320 } }
        Rectangle { width: parent.width; height: 26; color: "#0a202e"; border.color: "#4ec2da"; border.width: 1
            Text { x: 10; y: 6; text: "HUD-02 // CLASSIFIED TACTICAL DEFENSE & FORENSIC MATRIX"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 11; font.bold: true }
        }
        Column {
            x: 12; y: 34; width: parent.width - 24; spacing: 5
            Repeater {
                model: 6
                Text {
                    width: parent.width; elide: Text.ElideRight
                    property int li: (index + Math.floor(root.tick / 6)) % root.netLines.length
                    text: root.netLines[li]
                    color: index === 0 ? "#4ec2da" : (index === 5 ? "#76e0c6" : "#b8d6e0")
                    font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: (index === 0 || index === 5)
                }
            }
        }
    }

    // OVERLAPPING SMALL CLASSIFIED LEVEL OMEGA DRAWER B
    Rectangle {
        x: Math.round(root.width * 0.23); y: Math.round(root.height * 0.53)
        width: 318; height: 112
        color: "#f2030a12"; border.color: "#4ec2da"; border.width: 1; z: 36
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 760 } NumberAnimation { to: 0.97; duration: 280 } }
        Rectangle { width: parent.width; height: 22; color: "#0c2838"; border.color: "#4ec2da"; border.width: 1
            Text { x: 8; y: 4; text: "CLASSIFIED // LEVEL OMEGA ACCESS"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: true }
        }
        Rectangle { x: 10; y: 30; width: 164; height: 20; color: "#360c10"; border.color: "#e04444"; border.width: 1
            Text { anchors.centerIn: parent; text: "! COUNTER-INTRUSION ARMED"; color: "#e04444"; font.family: "JetBrains Mono"; font.pixelSize: 9; font.bold: true }
        }
        Text { x: 184; y: 33; text: "STATUS: GREEN"; color: "#76e0c6"; font.family: "JetBrains Mono"; font.pixelSize: 9; font.bold: true }
        Text { x: 10; y: 58; text: "ENCRYPTION LAYER : TRIPLE-LOCKED"; color: "#84a8b6"; font.family: "JetBrains Mono"; font.pixelSize: 9 }
        Text { x: 10; y: 74; text: "DARK-OPS STEALTH : ENGAGED [READY]"; color: "#76e0c6"; font.family: "JetBrains Mono"; font.pixelSize: 9 }
    }

    // HERO 3 (HUGE Right Operator Login & Live Gauges Drawer)
    Rectangle {
        anchors.right: parent.right; anchors.rightMargin: Math.round(root.width * 0.015)
        y: Math.round(root.height * 0.12)
        width: Math.min(500, Math.round(root.width * 0.28))
        height: Math.min(480, Math.round(root.height * 0.49))
        color: "#ea03090f"; border.color: "#4ec2da"; border.width: 1; z: 20
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 220 } NumberAnimation { to: 0.96; duration: 320 } }
        Rectangle { width: parent.width; height: 26; color: "#0a202e"; border.color: "#4ec2da"; border.width: 1
            Text { x: 10; y: 6; text: "HUD-03 // OPERATOR LOGIN & TELEMETRY"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 11; font.bold: true }
        }
        Canvas {
            id: gaugeCanvas
            x: 10; y: 34; width: parent.width - 20; height: 110
            onPaint: {
                var ctx = getContext("2d"); ctx.clearRect(0, 0, width, height);
                var vals = [0.22 + (root.tick % 10) * 0.02, 0.36, 0.98];
                var lbls = ["CPU", "ZRAM", "SHIELD"];
                for (var i = 0; i < 3; i++) {
                    var cx = (width / 6) * (i * 2 + 1), cy = 54, r = 36;
                    ctx.strokeStyle = "rgba(40,112,132,0.45)"; ctx.lineWidth = 4;
                    ctx.beginPath(); ctx.arc(cx, cy, r, Math.PI * 0.75, Math.PI * 2.25); ctx.stroke();
                    ctx.strokeStyle = (i === 2) ? "#76e0c6" : "#4ec2da"; ctx.lineWidth = 4;
                    ctx.beginPath(); ctx.arc(cx, cy, r, Math.PI * 0.75, Math.PI * (0.75 + 1.5 * vals[i])); ctx.stroke();
                    ctx.fillStyle = "#d8eef5"; ctx.font = "bold 11px JetBrains Mono"; ctx.textAlign = "center";
                    ctx.fillText(Math.round(vals[i] * 100) + "%", cx, cy + 4);
                    ctx.fillStyle = "#84a8b6"; ctx.font = "9px JetBrains Mono";
                    ctx.fillText(lbls[i], cx, cy + r + 10);
                }
            }
        }
        Column {
            x: 12; y: 152; width: parent.width - 24; spacing: 5
            Repeater {
                model: 7
                Text {
                    width: parent.width; elide: Text.ElideRight
                    property int li: (index + Math.floor(root.tick / 6)) % root.sysLines.length
                    text: root.sysLines[li]
                    color: index === 0 ? "#4ec2da" : (index === 6 ? "#76e0c6" : "#b8d6e0")
                    font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: (index === 0 || index === 6)
                }
            }
        }
    }

    // BOTTOM-RIGHT FLOATING DRAWER C (Official Mission Statement)
    Rectangle {
        anchors.right: parent.right; anchors.rightMargin: Math.round(root.width * 0.015)
        anchors.bottom: parent.bottom; anchors.bottomMargin: Math.round(root.height * 0.024)
        width: Math.min(540, Math.round(root.width * 0.30))
        height: Math.min(230, Math.round(root.height * 0.24))
        color: "#ea03090f"; border.color: "#4ec2da"; border.width: 1; z: 28
        opacity: 0
        SequentialAnimation on opacity { PauseAnimation { duration: 640 } NumberAnimation { to: 0.96; duration: 320 } }
        Rectangle { width: parent.width; height: 24; color: "#0a202e"; border.color: "#4ec2da"; border.width: 1
            Text { x: 10; y: 5; text: "HUD-04 // OFFICIAL MISSION & PRODUCT OVERVIEW"; color: "#d8eef5"; font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: true }
        }
        Column {
            x: 12; y: 32; width: parent.width - 24; spacing: 5
            Repeater {
                model: 5
                Text {
                    width: parent.width; elide: Text.ElideRight
                    text: root.missionLines[index]
                    color: index === 0 ? "#4ec2da" : (index === 4 ? "#76e0c6" : "#b8d6e0")
                    font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: (index === 0 || index === 4)
                }
            }
        }
    }
}
