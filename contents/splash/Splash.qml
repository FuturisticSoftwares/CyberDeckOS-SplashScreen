import QtQuick 2.15

// CyberDeckOS PROFESSIONAL v3.2.0 (NEON APEX ULTRA) — 8-Terminal Staggered Pop-Out Holographic Scanning KDE Splash Screen
Rectangle {
    id: root
    color: "#020612"
    property int stage: 0
    property int tick: 0

    property var stageLabels: [
        "[1/6] VERIFYING HARDENED DEBIAN 13 KERNEL & SHA-256 INTEGRITY SEAL...",
        "[2/6] POPPING 8-HUD WEB CRAWLER, SERVER DEFENSE & JAPAN/GLOBAL CCTV...",
        "[3/6] ARMING CYBER ANONYMOUS v3.8, WIREGUARD & PROXYCHAINS-NG...",
        "[4/6] LOADING CYBERAUDIT v3.2, ANTI-DDOS, DFIR LAB & MY LEAK CHECK...",
        "[5/6] SYNCING CYBERCONKY v3.5.2, V-DISPLAY v3.7, CYBERBROWSER v3.3 & AI...",
        "[6/6] CYBERDECK OS PROFESSIONAL v3.2.0 NEON APEX ULTRA — DESKTOP READY"
    ]

    property var hud01Lines: [
        "> SPIDER INIT :: https://futuristicsoftwares.dev",
        "> CRAWL [200] :: /index.html /cyberdeckos.html /store",
        "> TLS 1.3 + HSTS + STRICT CSP :: VERIFIED [A+]",
        "> WEBSHELL / BACKDOOR SCAN :: 0 THREATS FOUND",
        "> ROUTES MAPPED: 312 | EXPOSED .ENV/.GIT: 0 [OK]"
    ]
    property var hud02Lines: [
        "> NETMAP INIT :: PROBING NIC + LOOPBACK GUARD",
        "> SYN-SHIELD  :: tcp_syncookies=1 rp_filter=1",
        "> NFTABLES    :: MALFORMED XMAS/NULL DROP [ON]",
        "> ANTI-DDOS   :: L7 SCRUBBING PROXY READY [:8088]",
        "> SHA-256 SEAL:: 241/241 CORE FILES INTACT [OK]"
    ]
    property var hud03Lines: [
        "> CYBERTRACE  :: 8-REGISTRY PASSIVE OSINT ONLINE",
        "> CYBERSENTRY :: FINGERPRINT VPN-HOP CORRELATOR",
        "> CYBERUNMASK :: RIPE / ARIN / SHODAN / CRT.SH",
        "> WORLD 3D    :: GOD'S EYE + 322 LIVE SATELLITES",
        "> ZERO-TRACE  :: NO DIGITAL FOOTPRINT LEFT [OK]"
    ]
    property var hud04Lines: [
        "> DEBIAN BASE :: APT UPGRADED + LINUX 6.12 BBR",
        "> MEMORY      :: ZSTD 75% ZRAM + EARLYOOM ACTIVE",
        "> OLLAMA AI   :: LOCAL AGENTIC ENGINE [:11434]",
        "> MEDIA/GAMES :: MPV + VLC + STEAM + PROTON-GE",
        "> CYBERCONKY  :: v3.5.2 TURBO HUD LAUNCHING [OK]"
    ]
    property var hud05Lines: [
        "> CCTV MATRIX :: JAPAN TOKYO/FUJI/OSAKA JMA LIVE",
        "> PH / HK CAM :: PAGASA + 6 HK TRAFFIC MONITORS",
        "> AU / US CAM :: SYDNEY HARBOUR + SEATTLE I-5",
        "> SG TRAFFIC  :: 90 LIVE LTA EXPRESSWAY FEEDS",
        "> STREAM SYNC :: ZERO-FLICKER 8S SMOOTH [OK]"
    ]
    property var hud06Lines: [
        "> ANON MODE   :: v3.8 FAIL-CLOSED TOR + IPV6 DROP",
        "> DNS LOCK    :: IMMUTABLE 127.0.0.1:5353 ARMED",
        "> MULTI-ID    :: CH / NL / IS / JP / DE READY",
        "> WIREGUARD   :: CLOUDWARP + PROXYCHAINS-NG [OK]",
        "> MY LEAK CHK :: v3.4 1-CLICK INSPECTOR READY"
    ]
    property var hud07Lines: [
        "> DFIR LAB    :: v3.3 EMAIL HEADER HOP PARSER",
        "> SCAM TRIAGE :: RDAP ABUSE CONTACT RESOLVER",
        "> CRYPTO LAB  :: PUBLIC LEDGER FRAUD TRIAGE",
        "> EVIDENCE    :: SHA-256 CHAIN-OF-CUSTODY SEAL",
        "> CERT EXPORT :: PNP-ACG / NBI-CCD / DICT [OK]"
    ]
    property var hud08Lines: [
        "> CYBERBROWSER:: v3.3 LIVE SEARCH + WEB READER",
        "> V-DISPLAY   :: v3.7 PERSISTENT WORKSPACE READY",
        "> TRANSITIONS :: ANDROID OS 0.22x SCALE ACTIVE",
        "> THEMES PACK :: 21 NEON / CYBERNEON / HACKER",
        "> ALL 34 APPS :: VERIFIED & UP-TO-DATE [v3.2.0]"
    ]

    Timer {
        interval: 120
        running: true
        repeat: true
        onTriggered: {
            root.tick += 1;
            bgGrid.requestPaint();
        }
    }

    // Animated moving perspective grid + floating radar telemetry particles
    Canvas {
        id: bgGrid
        anchors.fill: parent
        renderStrategy: Canvas.Cooperative
        onPaint: {
            var ctx = getContext("2d");
            var w = width, h = height;
            ctx.clearRect(0, 0, w, h);

            var offset = (root.tick * 5) % 56;
            ctx.strokeStyle = "rgba(0, 245, 255, 0.085)";
            ctx.lineWidth = 1;
            for (var x = offset; x < w; x += 56) {
                ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, h); ctx.stroke();
            }
            ctx.strokeStyle = "rgba(255, 44, 245, 0.075)";
            for (var y = offset; y < h; y += 56) {
                ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(w, y); ctx.stroke();
            }

            // Sweeping orbital telemetry particles & packet trails
            for (var p = 0; p < 36; p++) {
                var px = ((p * 173 + root.tick * (3 + (p % 4))) % Math.max(1, w));
                var py = ((p * 97 + root.tick * (2 + (p % 3))) % Math.max(1, h));
                ctx.fillStyle = (p % 3 === 0) ? "rgba(0,245,255,0.52)" : ((p % 3 === 1) ? "rgba(255,44,245,0.44)" : "rgba(106,255,156,0.52)");
                ctx.fillRect(px, py, 3, 3);
            }
        }
    }

    // Dual neon horizontal & vertical laser scanbeams
    Rectangle {
        width: root.width; height: 2; color: "#00f5ff"; opacity: 0.42; y: 0
        NumberAnimation on y { from: 0; to: root.height; duration: 1900; loops: Animation.Infinite }
    }
    Rectangle {
        width: 2; height: root.height; color: "#ff2cf5"; opacity: 0.34; x: 0
        NumberAnimation on x { from: 0; to: root.width; duration: 2500; loops: Animation.Infinite }
    }

    // Reusable Staggered Pop-Out Holographic Scanning Terminal HUD Window
    Component {
        id: termHudComp
        Rectangle {
            property string panelTitle: ""
            property color accentColor: "#00f5ff"
            property color subColor: "#6aff9c"
            property var linesData: []
            property int popDelay: 120
            property int scrollShift: 0
            property bool slideFromLeft: true

            width: Math.min(410, Math.max(250, root.width * 0.255))
            height: Math.min(168, Math.max(122, (root.height - 96) / 4.2))
            radius: 0
            color: "#d4040d1e"
            border.color: accentColor
            border.width: 1.4
            opacity: 0
            scale: 0.86
            clip: true

            transform: Translate {
                id: slideTr
                x: slideFromLeft ? -48 : 48
                SequentialAnimation on x {
                    PauseAnimation { duration: popDelay }
                    NumberAnimation { to: 0; duration: 360; easing.type: Easing.OutBack }
                }
            }
            SequentialAnimation on opacity {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 0.96; duration: 300; easing.type: Easing.OutCubic }
            }
            SequentialAnimation on scale {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 1.0; duration: 340; easing.type: Easing.OutBack }
            }

            // Sharp Tactical Corner Reticle L-Brackets
            Rectangle { width: 12; height: 2; color: subColor; anchors.top: parent.top; anchors.left: parent.left }
            Rectangle { width: 2; height: 12; color: subColor; anchors.top: parent.top; anchors.left: parent.left }
            Rectangle { width: 12; height: 2; color: subColor; anchors.bottom: parent.bottom; anchors.right: parent.right }
            Rectangle { width: 2; height: 12; color: subColor; anchors.bottom: parent.bottom; anchors.right: parent.right }

            // Inner vertical scanning highlight sweep inside each HUD window
            Rectangle {
                width: parent.width; height: 18; opacity: 0.12
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "transparent" }
                    GradientStop { position: 0.5; color: accentColor }
                    GradientStop { position: 1.0; color: "transparent" }
                }
                y: 26
                NumberAnimation on y { from: 26; to: parent.height; duration: 1800 + (popDelay % 700); loops: Animation.Infinite }
            }

            Rectangle {
                id: hdrBar
                anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
                height: 24
                color: "#e6071a30"
                border.color: accentColor; border.width: 1
                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left; anchors.leftMargin: 8
                    spacing: 6
                    Rectangle { width: 7; height: 7; radius: 3.5; color: subColor; anchors.verticalCenter: parent.verticalCenter }
                    Text {
                        text: panelTitle
                        color: accentColor
                        font.family: "JetBrains Mono"; font.pixelSize: 9.5; font.bold: true
                    }
                }
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right; anchors.rightMargin: 8
                    text: "SCAN " + Math.min(100, Math.max(12, ((root.tick * 7 + scrollShift * 19) % 101))) + "%"
                    color: subColor
                    font.family: "JetBrains Mono"; font.pixelSize: 8.5; font.bold: true
                }
            }

            Column {
                anchors.top: hdrBar.bottom; anchors.topMargin: 5
                anchors.left: parent.left; anchors.leftMargin: 8
                anchors.right: parent.right; anchors.rightMargin: 8
                spacing: 3
                Repeater {
                    model: 4
                    Text {
                        width: parent.width
                        elide: Text.ElideRight
                        property int lineIdx: (index + Math.floor(root.tick / 3) + scrollShift) % Math.max(1, linesData.length)
                        text: linesData.length > 0 ? linesData[lineIdx] : ""
                        color: index === 3 ? subColor : "#dff6ff"
                        font.family: "JetBrains Mono"; font.pixelSize: 9.2
                        font.bold: index === 3
                    }
                }
            }
        }
    }

    // LEFT COLUMN: 4 Staggered Popping-Out Sci-Fi Terminal HUDs (HUD-01, HUD-03, HUD-05, HUD-07)
    Column {
        anchors.left: parent.left; anchors.leftMargin: 18
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-01] WEB CRAWLER & SPIDER"; item.accentColor = "#00f5ff"; item.subColor = "#6aff9c"; item.linesData = root.hud01Lines; item.popDelay = 100; item.scrollShift = 0; item.slideFromLeft = true; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-05] JAPAN & GLOBAL CCTV"; item.accentColor = "#38ecff"; item.subColor = "#6aff9c"; item.linesData = root.hud05Lines; item.popDelay = 700; item.scrollShift = 2; item.slideFromLeft = true; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-07] DFIR & CERT LAB v3.3"; item.accentColor = "#ffb648"; item.subColor = "#6aff9c"; item.linesData = root.hud07Lines; item.popDelay = 1220; item.scrollShift = 4; item.slideFromLeft = true; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-03] OSINT & ZERO-TRACE"; item.accentColor = "#6aff9c"; item.subColor = "#00f5ff"; item.linesData = root.hud03Lines; item.popDelay = 420; item.scrollShift = 1; item.slideFromLeft = true; }
        }
    }

    // RIGHT COLUMN: 4 Staggered Popping-Out Sci-Fi Terminal HUDs (HUD-02, HUD-06, HUD-08, HUD-04)
    Column {
        anchors.right: parent.right; anchors.rightMargin: 18
        anchors.verticalCenter: parent.verticalCenter
        spacing: 12
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-02] SERVER & ANTI-DDOS"; item.accentColor = "#ff2cf5"; item.subColor = "#00f5ff"; item.linesData = root.hud02Lines; item.popDelay = 260; item.scrollShift = 1; item.slideFromLeft = false; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-06] ANON MODE & VPN v3.8"; item.accentColor = "#ff4d8d"; item.subColor = "#6aff9c"; item.linesData = root.hud06Lines; item.popDelay = 940; item.scrollShift = 3; item.slideFromLeft = false; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-08] BROWSER & V-DISPLAY"; item.accentColor = "#00f5d4"; item.subColor = "#ffce46"; item.linesData = root.hud08Lines; item.popDelay = 1480; item.scrollShift = 5; item.slideFromLeft = false; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-04] KERNEL & OLLAMA AI"; item.accentColor = "#38ecff"; item.subColor = "#ffce46"; item.linesData = root.hud04Lines; item.popDelay = 560; item.scrollShift = 2; item.slideFromLeft = false; }
        }
    }

    // Center Rotating Radar Sonar + Triple Counter-Rotating Holographic Core + Official F-Shield Emblem
    Item {
        anchors.centerIn: parent
        width: 520
        height: 420

        Canvas {
            id: radarCone
            width: 248; height: 248
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                var grad = ctx.createRadialGradient(cx, cy, 20, cx, cy, 118);
                grad.addColorStop(0, "rgba(0, 245, 255, 0.34)");
                grad.addColorStop(1, "rgba(106, 255, 156, 0.02)");
                ctx.fillStyle = grad;
                ctx.beginPath(); ctx.moveTo(cx, cy); ctx.arc(cx, cy, 118, 0, Math.PI * 0.42); ctx.closePath(); ctx.fill();
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 2200; loops: Animation.Infinite }
        }

        Canvas {
            id: outerRing
            width: 230; height: 230
            anchors.centerIn: radarCone
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#00f5ff"; ctx.lineWidth = 3.2;
                ctx.beginPath(); ctx.arc(cx, cy, 102, 0.15, Math.PI * 1.45); ctx.stroke();
                ctx.strokeStyle = "#6aff9c"; ctx.lineWidth = 2.4;
                ctx.beginPath(); ctx.arc(cx, cy, 82, Math.PI * 0.65, Math.PI * 1.9); ctx.stroke();
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 3000; loops: Animation.Infinite }
        }

        Canvas {
            id: midRing
            width: 160; height: 160
            anchors.centerIn: radarCone
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#ff2cf5"; ctx.lineWidth = 2.4;
                for (var i = 0; i < 6; i++) {
                    ctx.beginPath(); ctx.arc(cx, cy, 68, i * Math.PI / 3, i * Math.PI / 3 + 0.58); ctx.stroke();
                }
            }
            RotationAnimation on rotation { from: 360; to: 0; duration: 2100; loops: Animation.Infinite }
        }

        Rectangle {
            width: 88; height: 88; radius: 44
            color: "#051426"; border.color: "#00f5ff"; border.width: 2
            anchors.centerIn: radarCone
            Image {
                anchors.centerIn: parent; width: 66; height: 66
                source: "/usr/share/pixmaps/cyberdeckos-logo.png"
                fillMode: Image.PreserveAspectFit; smooth: true
            }
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { to: 1.09; duration: 680; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.95; duration: 680; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: titleTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: radarCone.bottom; anchors.topMargin: 12
            text: "CYBERDECK OS"
            color: "#e8fbff"
            font.family: "JetBrains Mono"; font.pixelSize: 32; font.bold: true; font.letterSpacing: 7
        }

        Text {
            id: subTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleTxt.bottom; anchors.topMargin: 4
            text: "PROFESSIONAL v3.2.0 NEON APEX ULTRA  //  FUTURISTICSOFTWARES.DEV"
            color: "#ff2cf5"
            font.family: "JetBrains Mono"; font.pixelSize: 10.5; font.bold: true; font.letterSpacing: 1.3
        }

        Rectangle {
            id: barTrack
            width: 410; height: 7; radius: 0
            color: "#091b2e"; border.color: "#1b5678"; border.width: 1
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: subTxt.bottom; anchors.topMargin: 16
            Rectangle {
                height: parent.height
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#00f5ff" }
                    GradientStop { position: 0.5; color: "#ff2cf5" }
                    GradientStop { position: 1.0; color: "#6aff9c" }
                }
                width: Math.max(44, Math.min(parent.width, (Math.max(1, stage) / 6.0) * parent.width))
                Behavior on width { NumberAnimation { duration: 280; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barTrack.bottom; anchors.topMargin: 9
            text: stageLabels[Math.max(0, Math.min(stageLabels.length - 1, stage))]
            color: "#6aff9c"
            font.family: "JetBrains Mono"; font.pixelSize: 9.8; font.letterSpacing: 0.7
        }
    }
}
