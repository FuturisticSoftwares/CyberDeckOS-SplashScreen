import QtQuick 2.15

// CyberDeckOS PROFESSIONAL v3.1.0 (NEON APEX) — Hollywood Sci-Fi Multi-Terminal Pop-Out KDE Splash Screen
Rectangle {
    id: root
    color: "#020612"
    property int stage: 0
    property int tick: 0

    property var stageLabels: [
        "[1/6] VERIFYING HARDENED KERNEL & SHA-256 INTEGRITY SEAL...",
        "[2/6] INITIALIZING MULTI-TERMINAL WEB CRAWLER & SERVER DEFENSE...",
        "[3/6] ARMING ZERO-LEAK TOR SHIELD, WIREGUARD & PROXYCHAINS...",
        "[4/6] LOADING CYBERAUDIT STUDIO, CYBERSHIELD ANTI-DDOS & OSINT...",
        "[5/6] SYNCING CYBERCONKY v3.5.2, 21 NEON THEMES & LOCAL OLLAMA AI...",
        "[6/6] CYBERDECK OS v3.1.0 NEON APEX — OPERATOR DESKTOP READY"
    ]

    property var crawlLines: [
        "> SPIDER INIT :: https://futuristicsoftwares.dev",
        "> CRAWL [200] :: /index.html /store.html /security.html",
        "> CRAWL [200] :: /cyberdeckos.html /cyberdeckos-guide",
        "> TLS 1.3 + HSTS + STRICT CSP :: VERIFIED [A+]",
        "> WAF SHIELD  :: CLOUDFLARE ANYCAST EDGE LOCKED",
        "> WEBSHELL / BACKDOOR SCAN :: 0 THREATS FOUND",
        "> ROUTES MAPPED: 294  |  EXPOSED .ENV/.GIT: 0"
    ]
    property var serverLines: [
        "> NETMAP INIT :: PROBING NIC enp0s3 + LOOPBACK",
        "> SOCKET AUDIT:: 0 EXPOSED NON-LOOPBACK TCP PORTS",
        "> SYN-SHIELD  :: tcp_syncookies=1  rp_filter=1",
        "> NFTABLES    :: MALFORMED XMAS/NULL FLAGS DROP",
        "> ANTI-DDOS   :: L7 SCRUBBING PROXY READY [:8088]",
        "> SHA-256 SEAL:: 241/241 SYSTEM FILES INTACT",
        "> GOV & DATACENTER DEFENSE ENGINE :: ONLINE [OK]"
    ]
    property var osintLines: [
        "> OPSEC AUDIT :: ZERO OS TELEMETRY VERIFIED",
        "> ANON SHIELD :: NF_TABLES FAIL-CLOSED READY",
        "> DNS LOCK    :: IMMUTABLE 127.0.0.1:5353 ARMED",
        "> CYBERTRACE  :: 8-REGISTRY PASSIVE OSINT ONLINE",
        "> CYBERSENTRY :: FINGERPRINT VPN-HOP CORRELATOR",
        "> CYBERUNMASK :: RIPE / ARIN / SHODAN / CRT.SH",
        "> ZERO-TRACE  :: NO DIGITAL FOOTPRINT LEFT [OK]"
    ]
    property var aiLines: [
        "> KERNEL      :: DEBIAN 13 + TCP BBR + MGLRU",
        "> MEMORY      :: ZSTD 75% ZRAM + EARLYOOM ACTIVE",
        "> OLLAMA AI   :: LOCAL AGENTIC ENGINE [:11434]",
        "> CYBERBROWSER:: v3.1 GPU ACCEL + 150+ BLOCKER",
        "> MEDIA/GAMES :: MPV + VLC + STEAM + PROTON-GE",
        "> TRANSITIONS :: ANDROID OS 0.22x SCALE ACTIVE",
        "> CYBERCONKY  :: v3.5.2 VM-TURBO LAUNCHING..."
    ]

    Timer {
        interval: 160
        running: true
        repeat: true
        onTriggered: {
            root.tick += 1;
            bgGrid.requestPaint();
        }
    }

    // Animated moving perspective grid + floating radar particles background
    Canvas {
        id: bgGrid
        anchors.fill: parent
        renderStrategy: Canvas.Cooperative
        onPaint: {
            var ctx = getContext("2d");
            var w = width, h = height;
            ctx.clearRect(0, 0, w, h);

            var offset = (root.tick * 5) % 60;
            ctx.strokeStyle = "rgba(0, 245, 255, 0.08)";
            ctx.lineWidth = 1;
            for (var x = offset; x < w; x += 60) {
                ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, h); ctx.stroke();
            }
            ctx.strokeStyle = "rgba(255, 44, 245, 0.07)";
            for (var y = offset; y < h; y += 60) {
                ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(w, y); ctx.stroke();
            }

            // Drifting neon telemetry particles
            for (var p = 0; p < 28; p++) {
                var px = ((p * 173 + root.tick * (2 + (p % 3))) % Math.max(1, w));
                var py = ((p * 97 + root.tick * (1 + (p % 4))) % Math.max(1, h));
                ctx.fillStyle = (p % 3 === 0) ? "rgba(0,245,255,0.45)" : ((p % 3 === 1) ? "rgba(255,44,245,0.40)" : "rgba(106,255,156,0.45)");
                ctx.fillRect(px, py, 3, 3);
            }
        }
    }

    // Dual neon horizontal & vertical laser scanbeams
    Rectangle {
        width: root.width; height: 2; color: "#00f5ff"; opacity: 0.35; y: 0
        NumberAnimation on y { from: 0; to: root.height; duration: 2200; loops: Animation.Infinite }
    }
    Rectangle {
        width: 2; height: root.height; color: "#ff2cf5"; opacity: 0.28; x: 0
        NumberAnimation on x { from: 0; to: root.width; duration: 2900; loops: Animation.Infinite }
    }

    // Reusable Sci-Fi Pop-Out Terminal HUD Panel Component
    Component {
        id: termHudComp
        Rectangle {
            property string panelTitle: ""
            property color accentColor: "#00f5ff"
            property color subColor: "#6aff9c"
            property var linesData: []
            property int popDelay: 120
            property int scrollShift: 0

            width: Math.min(460, Math.max(290, root.width * 0.27))
            height: 178
            radius: 6
            color: "#cc040d1e"
            border.color: accentColor
            border.width: 1.5
            opacity: 0
            scale: 0.88

            SequentialAnimation on opacity {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 0.95; duration: 360; easing.type: Easing.OutCubic }
            }
            SequentialAnimation on scale {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 1.0; duration: 380; easing.type: Easing.OutBack }
            }

            Rectangle {
                id: hdrBar
                anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
                height: 28; radius: 5
                color: "#dd071a30"
                border.color: accentColor; border.width: 1
                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left; anchors.leftMargin: 10
                    spacing: 7
                    Rectangle { width: 8; height: 8; radius: 4; color: subColor; anchors.verticalCenter: parent.verticalCenter }
                    Text {
                        text: panelTitle
                        color: accentColor
                        font.family: "JetBrains Mono"; font.pixelSize: 10; font.bold: true
                    }
                }
            }

            Column {
                anchors.top: hdrBar.bottom; anchors.topMargin: 8
                anchors.left: parent.left; anchors.leftMargin: 10
                anchors.right: parent.right; anchors.rightMargin: 10
                spacing: 5
                Repeater {
                    model: 5
                    Text {
                        width: parent.width
                        elide: Text.ElideRight
                        property int lineIdx: (index + Math.floor(root.tick / 3) + scrollShift) % Math.max(1, linesData.length)
                        text: linesData.length > 0 ? linesData[lineIdx] : ""
                        color: index === 4 ? subColor : "#dff6ff"
                        font.family: "JetBrains Mono"; font.pixelSize: 10
                        font.bold: index === 4
                    }
                }
            }
        }
    }

    // 4 Popping-Out Sci-Fi Terminal HUD Windows around the 4 corners!
    Loader {
        sourceComponent: termHudComp
        anchors.top: parent.top; anchors.topMargin: 32
        anchors.left: parent.left; anchors.leftMargin: 28
        onLoaded: {
            item.panelTitle = "◈ [HUD-01] WEB CRAWLER & SPIDER // LIVE";
            item.accentColor = "#00f5ff"; item.subColor = "#6aff9c";
            item.linesData = root.crawlLines; item.popDelay = 100; item.scrollShift = 0;
        }
    }
    Loader {
        sourceComponent: termHudComp
        anchors.top: parent.top; anchors.topMargin: 32
        anchors.right: parent.right; anchors.rightMargin: 28
        onLoaded: {
            item.panelTitle = "◈ [HUD-02] SERVER & BACKEND SCANNER";
            item.accentColor = "#ff2cf5"; item.subColor = "#00f5ff";
            item.linesData = root.serverLines; item.popDelay = 280; item.scrollShift = 1;
        }
    }
    Loader {
        sourceComponent: termHudComp
        anchors.bottom: parent.bottom; anchors.bottomMargin: 32
        anchors.left: parent.left; anchors.leftMargin: 28
        onLoaded: {
            item.panelTitle = "◈ [HUD-03] OSINT & ZERO-TRACE SHIELD";
            item.accentColor = "#6aff9c"; item.subColor = "#00f5ff";
            item.linesData = root.osintLines; item.popDelay = 460; item.scrollShift = 2;
        }
    }
    Loader {
        sourceComponent: termHudComp
        anchors.bottom: parent.bottom; anchors.bottomMargin: 32
        anchors.right: parent.right; anchors.rightMargin: 28
        onLoaded: {
            item.panelTitle = "◈ [HUD-04] NEON KERNEL & OLLAMA AI";
            item.accentColor = "#38ecff"; item.subColor = "#ffce46";
            item.linesData = root.aiLines; item.popDelay = 640; item.scrollShift = 3;
        }
    }

    // Center Triple Counter-Rotating Holographic Core + Official CyberDeckOS Logo + Progress Bar
    Item {
        anchors.centerIn: parent
        width: 560
        height: 410

        Canvas {
            id: outerRing
            width: 220; height: 220
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#00f5ff"; ctx.lineWidth = 3.4;
                ctx.beginPath(); ctx.arc(cx, cy, 98, 0.15, Math.PI * 1.45); ctx.stroke();
                ctx.strokeStyle = "#6aff9c"; ctx.lineWidth = 2.4;
                ctx.beginPath(); ctx.arc(cx, cy, 78, Math.PI * 0.65, Math.PI * 1.9); ctx.stroke();
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 3200; loops: Animation.Infinite }
        }

        Canvas {
            id: midRing
            width: 156; height: 156
            anchors.centerIn: outerRing
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#ff2cf5"; ctx.lineWidth = 2.4;
                for (var i = 0; i < 6; i++) {
                    ctx.beginPath(); ctx.arc(cx, cy, 68, i * Math.PI / 3, i * Math.PI / 3 + 0.58); ctx.stroke();
                }
            }
            RotationAnimation on rotation { from: 360; to: 0; duration: 2400; loops: Animation.Infinite }
        }

        Rectangle {
            width: 86; height: 86; radius: 43
            color: "#051426"; border.color: "#00f5ff"; border.width: 2
            anchors.centerIn: outerRing
            Image {
                anchors.centerIn: parent; width: 64; height: 64
                source: "/usr/share/pixmaps/cyberdeckos-logo.png"
                fillMode: Image.PreserveAspectFit; smooth: true
            }
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { to: 1.09; duration: 750; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.95; duration: 750; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: titleTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: outerRing.bottom; anchors.topMargin: 18
            text: "CYBERDECK OS"
            color: "#e8fbff"
            font.family: "JetBrains Mono"; font.pixelSize: 32; font.bold: true; font.letterSpacing: 7
        }

        Text {
            id: subTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleTxt.bottom; anchors.topMargin: 5
            text: "PROFESSIONAL v3.1.0 NEON APEX  //  FUTURISTICSOFTWARES.DEV"
            color: "#ff2cf5"
            font.family: "JetBrains Mono"; font.pixelSize: 11; font.bold: true; font.letterSpacing: 1.4
        }

        Rectangle {
            id: barTrack
            width: 420; height: 7; radius: 4
            color: "#091b2e"; border.color: "#1b5678"; border.width: 1
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: subTxt.bottom; anchors.topMargin: 20
            Rectangle {
                height: parent.height; radius: 4
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#00f5ff" }
                    GradientStop { position: 0.5; color: "#ff2cf5" }
                    GradientStop { position: 1.0; color: "#6aff9c" }
                }
                width: Math.max(44, Math.min(parent.width, (Math.max(1, stage) / 6.0) * parent.width))
                Behavior on width { NumberAnimation { duration: 300; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barTrack.bottom; anchors.topMargin: 10
            text: stageLabels[Math.max(0, Math.min(stageLabels.length - 1, stage))]
            color: "#6aff9c"
            font.family: "JetBrains Mono"; font.pixelSize: 10; font.letterSpacing: 0.8
        }
    }
}
