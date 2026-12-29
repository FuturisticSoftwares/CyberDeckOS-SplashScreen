import QtQuick 2.15

// CyberDeckOS PROFESSIONAL v3.2.1 (NEON APEX ULTRA) — 10 BIGGER Cinematic Staggered Pop-Out Multi-Terminal Holographic KDE Splash Screen
Rectangle {
    id: root
    color: "#020612"
    property int stage: 0
    property int tick: 0

    property var stageLabels: [
        "[1/6] VERIFYING HARDENED DEBIAN 13 KERNEL, APPARMOR & SHA-256 SEAL...",
        "[2/6] POPPING 10 BIG MULTI-HUD WEB CRAWLER, PORT SCANNER & SERVER CONSOLES...",
        "[3/6] ARMING CYBER ANONYMOUS v3.8, WIREGUARD, PROXYCHAINS & JAPAN CCTV...",
        "[4/6] LOADING CYBERAUDIT v3.2, ANTI-DDOS, DFIR LAB & MY LEAK CHECK...",
        "[5/6] SYNCING KWIN EGL TURBO, CYBERCONKY v3.5.2, V-DISPLAY & STEAM/GAMEMODE...",
        "[6/6] CYBERDECK OS PROFESSIONAL v3.2.1 NEON APEX ULTRA — DESKTOP READY"
    ]

    property var hud01Lines: [
        "$ cyber-spider --deep --tls --waf https://futuristicsoftwares.dev",
        "[200 OK] GET /index.html          11ms  CSP:STRICT  TLSv1.3",
        "[200 OK] GET /cyberdeckos.html    14ms  HSTS:MAX    HTTP/3",
        "[WAF   ] SQLi / XSS / Webshell Probes -> 0 BYPASS DETECTED",
        "[AUDIT ] /.env /.git /wp-admin    404 LOCKED • ZERO LEAKS",
        "[PASS  ] 312/312 ROUTES MAPPED :: GRADE A+ HARDENED [OK] █"
    ]
    property var hud02Lines: [
        "$ nmap -sV -sC --open -T4 10.0.0.0/24 --defend-audit",
        "[PROBE ] 127.0.0.1 FS-VAULT       LOOPBACK-ONLY LOCKED",
        "[OPEN  ] 443/tcp https nginx/1.26 TLSv1.3 AES-256-GCM",
        "[DROP  ] 3306 / 5432 / 6379 tcp   FIREWALLED [DENY]",
        "[DDOS  ] CYBERSHIELD L7 SCRUBBER  ARMED [:8088] • SYN-COOKIE",
        "[PASS  ] 241/241 CORE FILES SHA-256 SEAL INTACT [OK] █"
    ]
    property var hud03Lines: [
        "$ tcpdump -i eth0 -nn --filter-anom --bgp-verify",
        "[PKT   ] 104.21.44.18:443 -> LOCAL TLSv1.3  64B [VALID]",
        "[DROP  ] Malformed TCP NULL scan -> NFTABLES BLACKHOLE",
        "[BGP   ] AS13335 Anycast RPKI Route Validation: GREEN",
        "[NET   ] TCP BBR + FQ + rmem_max=16M • 14,820 pkt/s",
        "[PASS  ] ZERO CREDENTIAL / DNS / WEBRTC LEAKS [OK] █"
    ]
    property var hud04Lines: [
        "$ cybertrace --rdap --whois --crtsh --asn --world3d",
        "[RDAP  ] ARIN / RIPE / APNIC / LACNIC / AFRINIC ONLINE",
        "[UNMASK] CT Transparency SSL SAN + Historical DNS Ready",
        "[DFIR  ] SMTP Hop Parser + Crypto Fraud Triage ACTIVE",
        "[CERT  ] PNP-ACG / NBI-CCD / DICT / FBI IC3 Export OK",
        "[PASS  ] GOD'S EYE 3D + 322 SATELLITES SYNCED [OK] █"
    ]
    property var hud05Lines: [
        "$ cyberaudit --nikto --owasp-zap --sslscan --headers",
        "[NIKTO ] HTTP Methods, Banners & Path Traversal: CLEAN",
        "[PASS  ] Strict CSP + HSTS Preload + Anti-Webshell Lock",
        "[PASS  ] SSRF Private IPv4/IPv6 Redirect Guard ACTIVE",
        "[TOOLS ] Nikto + WhatWeb + Gobuster + FFUF + SSLScan",
        "[PASS  ] 0 CRITICAL • 0 HIGH • POSTURE 99.8/100 [OK] █"
    ]
    property var hud06Lines: [
        "$ cyber-anonymous --tor --wg0 --proxychains --leakcheck",
        "[TOR   ] Fail-Closed 3-Hop Circuit [CH -> NL -> IS]",
        "[WG0   ] WireGuard (0750 sudo) + CloudWARP Tunnel OK",
        "[MULTI ] 5 Global Personas Armed (CH/NL/IS/JP/DE)",
        "[PROXY ] ProxyChains-NG v3.1 + Loopback Auto-Heal ON",
        "[PASS  ] MY LEAK CHECK v3.4 :: 0 IP/DNS/WEBRTC [OK] █"
    ]
    property var hud07Lines: [
        "$ cybercctv --sync --regions JP,PH,HK,SG,AU,US --smooth",
        "[JP-CAM] Tokyo / Kanto + Mt. Fuji + Osaka JMA LIVE",
        "[PH/HK ] DOST-PAGASA + 6 Hong Kong Traffic Cameras",
        "[SG-CAM] 90 Live LTA Expressway Cameras Streaming",
        "[RBAC  ] Visitor (6 Cams) / Admin (100+) Zero-Leak",
        "[PASS  ] ZERO-FLICKER 8S SMOOTH MATRIX LIVE [OK] █"
    ]
    property var hud08Lines: [
        "$ cyberdeckos-optimize.sh --master --apparmor --gamemode",
        "[APT   ] Debian 13 Upgraded • Linux 6.12 + AppArmor",
        "[MEM   ] vm.swappiness=10 • zstd ZRAM • BFQ I/O",
        "[KWIN  ] EGL + Adaptive BufferSwap • 100% Visuals Intact",
        "[GAME  ] i386 Multiarch + Feral GameMode + Ollama AI",
        "[PASS  ] 34/34 APPS + 51/51 PY MODULES VERIFIED [OK] █"
    ]
    property var hud09Lines: [
        "$ watch -n 1 cyberdeck-netscan --global-nodes --live-crawl",
        "[NODE-01] TOKYO-JP   103.4.x.x  RTT:18ms  TLS1.3  WAF:ON",
        "[NODE-02] MANILA-PH  112.198.x  RTT:04ms  HTTP/3  SHIELD",
        "[NODE-03] SINGAPORE  128.199.x  RTT:34ms  LTA-90  LIVE",
        "[NODE-04] FRANKFURT  185.22.x   RTT:92ms  DNSSEC  VERIFIED",
        "[STATUS ] 1,248 ENDPOINTS AUDITED • 0 BREACHES • 99.98% █"
    ]
    property var hud10Lines: [
        "[ OK ] Linux 6.12 + TCP BBR + BFQ + vm.swappiness=10 + AppArmor",
        "[ OK ] KWin EGL + Adaptive BufferSwap (100% Holographic UI Intact)",
        "[ OK ] Disabled Baloo / bluetooth / cups / avahi -> Blazing Boot",
        "[ OK ] Armed CyberBrowser v3.3 + CyberConky v3.5.2 + V-Display v3.7",
        "[ OK ] Verified 34/34 Apps + Steam/GameMode + Minimal 4K Wallpapers",
        "[DONE] CYBERDECK OS v3.2.1 NEON APEX ULTRA — LAUNCHING DESKTOP █"
    ]

    Timer {
        interval: 110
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

            var cell = 84;
            var ox = (root.tick * 2) % cell;
            var oy = (root.tick * 1) % cell;
            var pulse = 0.72 + 0.28 * Math.sin(root.tick * 0.08);
            ctx.strokeStyle = "rgba(0, 235, 255, " + (0.042 * pulse).toFixed(4) + ")";
            ctx.lineWidth = 1;
            for (var x = ox; x < w; x += cell) {
                ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, h); ctx.stroke();
            }
            ctx.strokeStyle = "rgba(195, 65, 255, " + (0.032 * pulse).toFixed(4) + ")";
            for (var y = oy; y < h; y += cell) {
                ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(w, y); ctx.stroke();
            }
            ctx.fillStyle = "rgba(106, 255, 156, " + (0.14 * pulse).toFixed(4) + ")";
            for (var ix = ox; ix < w; ix += cell) {
                for (var iy = oy; iy < h; iy += cell) {
                    ctx.fillRect(ix - 1, iy - 1, 2, 2);
                }
            }

            for (var p = 0; p < 42; p++) {
                var px = ((p * 173 + root.tick * (3 + (p % 4))) % Math.max(1, w));
                var py = ((p * 97 + root.tick * (2 + (p % 3))) % Math.max(1, h));
                ctx.fillStyle = (p % 3 === 0) ? "rgba(0,245,255,0.55)" : ((p % 3 === 1) ? "rgba(255,44,245,0.48)" : "rgba(106,255,156,0.55)");
                ctx.fillRect(px, py, 3, 3);
            }
        }
    }

    // Dual neon horizontal & vertical laser scanbeams
    Rectangle {
        width: root.width; height: 2; color: "#00f5ff"; opacity: 0.45; y: 0
        NumberAnimation on y { from: 0; to: root.height; duration: 1750; loops: Animation.Infinite }
    }
    Rectangle {
        width: 2; height: root.height; color: "#ff2cf5"; opacity: 0.36; x: 0
        NumberAnimation on x { from: 0; to: root.width; duration: 2300; loops: Animation.Infinite }
    }

    // Reusable BIG Staggered Pop-Out Holographic Scanning Terminal HUD Window
    Component {
        id: termHudComp
        Rectangle {
            property string panelTitle: ""
            property color accentColor: "#00f5ff"
            property color subColor: "#6aff9c"
            property var linesData: []
            property int popDelay: 100
            property int scrollShift: 0
            property string slideDir: "left"   // "left", "right", "top", "bottom"
            property real customW: Math.min(640, Math.max(300, root.width * 0.332))
            property real customH: Math.min(248, Math.max(145, (root.height - 54) / 4.08))
            property int visibleRows: 5

            width: customW
            height: customH
            radius: 0
            color: "#dc030b1a"
            border.color: accentColor
            border.width: 1.6
            opacity: 0
            scale: 0.84
            clip: true

            transform: Translate {
                x: slideDir === "left" ? -64 : (slideDir === "right" ? 64 : 0)
                y: slideDir === "top" ? -48 : (slideDir === "bottom" ? 48 : 0)
                SequentialAnimation on x {
                    PauseAnimation { duration: popDelay }
                    NumberAnimation { to: 0; duration: 340; easing.type: Easing.OutBack }
                }
                SequentialAnimation on y {
                    PauseAnimation { duration: popDelay }
                    NumberAnimation { to: 0; duration: 340; easing.type: Easing.OutBack }
                }
            }
            SequentialAnimation on opacity {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 0.97; duration: 280; easing.type: Easing.OutCubic }
            }
            SequentialAnimation on scale {
                PauseAnimation { duration: popDelay }
                NumberAnimation { to: 1.0; duration: 320; easing.type: Easing.OutBack }
            }

            // Sharp Tactical 4-Corner Reticle L-Brackets
            Rectangle { width: 16; height: 2.5; color: subColor; anchors.top: parent.top; anchors.left: parent.left }
            Rectangle { width: 2.5; height: 16; color: subColor; anchors.top: parent.top; anchors.left: parent.left }
            Rectangle { width: 16; height: 2.5; color: subColor; anchors.top: parent.top; anchors.right: parent.right }
            Rectangle { width: 2.5; height: 16; color: subColor; anchors.top: parent.top; anchors.right: parent.right }
            Rectangle { width: 16; height: 2.5; color: subColor; anchors.bottom: parent.bottom; anchors.left: parent.left }
            Rectangle { width: 2.5; height: 16; color: subColor; anchors.bottom: parent.bottom; anchors.left: parent.left }
            Rectangle { width: 16; height: 2.5; color: subColor; anchors.bottom: parent.bottom; anchors.right: parent.right }
            Rectangle { width: 2.5; height: 16; color: subColor; anchors.bottom: parent.bottom; anchors.right: parent.right }

            // Inner vertical scanning highlight sweep
            Rectangle {
                width: parent.width; height: 22; opacity: 0.14
                gradient: Gradient {
                    GradientStop { position: 0.0; color: "transparent" }
                    GradientStop { position: 0.5; color: accentColor }
                    GradientStop { position: 1.0; color: "transparent" }
                }
                y: 28
                NumberAnimation on y { from: 28; to: parent.height - 14; duration: 1550 + (popDelay % 650); loops: Animation.Infinite }
            }

            Rectangle {
                id: hdrBar
                anchors.top: parent.top; anchors.left: parent.left; anchors.right: parent.right
                height: 27
                color: "#eb071c34"
                border.color: accentColor; border.width: 1
                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.left: parent.left; anchors.leftMargin: 9
                    spacing: 7
                    Rectangle { width: 8; height: 8; radius: 4; color: subColor; anchors.verticalCenter: parent.verticalCenter }
                    Text {
                        text: panelTitle
                        color: accentColor
                        font.family: "JetBrains Mono"; font.pixelSize: 10.5; font.bold: true
                    }
                }
                Text {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right; anchors.rightMargin: 9
                    text: "SCAN " + Math.min(100, Math.max(18, ((root.tick * 8 + scrollShift * 17) % 101))) + "%"
                    color: subColor
                    font.family: "JetBrains Mono"; font.pixelSize: 9.5; font.bold: true
                }
            }

            Column {
                anchors.top: hdrBar.bottom; anchors.topMargin: 6
                anchors.left: parent.left; anchors.leftMargin: 10
                anchors.right: parent.right; anchors.rightMargin: 10
                spacing: 4
                Repeater {
                    model: visibleRows
                    Text {
                        width: parent.width
                        elide: Text.ElideRight
                        property int lineIdx: (index + Math.floor(root.tick / 3) + scrollShift) % Math.max(1, linesData.length)
                        property string lineTxt: linesData.length > 0 ? linesData[lineIdx] : ""
                        text: (index === visibleRows - 1 && (root.tick % 2 === 0)) ? lineTxt : lineTxt.replace(" █", "")
                        color: lineTxt.indexOf("$") === 0 ? accentColor : ((index === visibleRows - 1 || lineTxt.indexOf("[PASS") === 0 || lineTxt.indexOf("[ OK ]") === 0) ? subColor : "#dff6ff")
                        font.family: "JetBrains Mono"; font.pixelSize: 10.2
                        font.bold: (index === 0 || index === visibleRows - 1)
                    }
                }
            }

            // Bottom progress bar inside each HUD
            Rectangle {
                anchors.left: parent.left; anchors.right: parent.right; anchors.bottom: parent.bottom
                anchors.margins: 8
                height: 6; color: "#091a30"; border.color: accentColor; border.width: 1
                Rectangle {
                    anchors.left: parent.left; anchors.top: parent.top; anchors.bottom: parent.bottom
                    width: parent.width * Math.min(1.0, Math.max(0.22, ((root.tick * 7 + scrollShift * 19) % 101) / 100.0))
                    color: subColor
                }
            }
        }
    }

    // LEFT FLANK: 4 BIGGER Staggered Popping-Out Sci-Fi Terminal HUDs (HUD-01, HUD-03, HUD-04, HUD-07)
    Column {
        anchors.left: parent.left; anchors.leftMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        spacing: 9
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-01] WEB CRAWLER & SPIDER // LIVE"; item.accentColor = "#00f5ff"; item.subColor = "#6aff9c"; item.linesData = root.hud01Lines; item.popDelay = 80; item.scrollShift = 0; item.slideDir = "left"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-03] LIVE PACKET SNIFFER & BGP"; item.accentColor = "#6aff9c"; item.subColor = "#00f5ff"; item.linesData = root.hud03Lines; item.popDelay = 480; item.scrollShift = 1; item.slideDir = "left"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-04] OSINT ATTRIBUTION & TRACE"; item.accentColor = "#ffb648"; item.subColor = "#6aff9c"; item.linesData = root.hud04Lines; item.popDelay = 760; item.scrollShift = 2; item.slideDir = "left"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-07] JAPAN & GLOBAL CCTV MATRIX"; item.accentColor = "#00f5d4"; item.subColor = "#ffce46"; item.linesData = root.hud07Lines; item.popDelay = 1040; item.scrollShift = 3; item.slideDir = "left"; }
        }
    }

    // RIGHT FLANK: 4 BIGGER Staggered Popping-Out Sci-Fi Terminal HUDs (HUD-02, HUD-05, HUD-06, HUD-08)
    Column {
        anchors.right: parent.right; anchors.rightMargin: 10
        anchors.verticalCenter: parent.verticalCenter
        spacing: 9
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-02] DATA SERVER & PORT SCANNER"; item.accentColor = "#ff2cf5"; item.subColor = "#00f5ff"; item.linesData = root.hud02Lines; item.popDelay = 210; item.scrollShift = 1; item.slideDir = "right"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-05] OWASP & VULNERABILITY SCAN"; item.accentColor = "#38ecff"; item.subColor = "#6aff9c"; item.linesData = root.hud05Lines; item.popDelay = 620; item.scrollShift = 2; item.slideDir = "right"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-06] ANON SHIELD & WIREGUARD v3.8"; item.accentColor = "#ff4d8d"; item.subColor = "#6aff9c"; item.linesData = root.hud06Lines; item.popDelay = 900; item.scrollShift = 3; item.slideDir = "right"; }
        }
        Loader {
            sourceComponent: termHudComp
            onLoaded: { item.panelTitle = "◈ [HUD-08] KERNEL, KWIN EGL & STEAM AI"; item.accentColor = "#b56cff"; item.subColor = "#6aff9c"; item.linesData = root.hud08Lines; item.popDelay = 1180; item.scrollShift = 4; item.slideDir = "right"; }
        }
    }

    // TOP-CENTER BIG WIDE TELEMETRY CONSOLE (HUD-09)
    Loader {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top; anchors.topMargin: 10
        sourceComponent: termHudComp
        onLoaded: {
            item.panelTitle = "◈ [HUD-09] GLOBAL WEB & DATA-CENTER LIVE SCAN";
            item.accentColor = "#00f5ff"; item.subColor = "#ff2cf5";
            item.linesData = root.hud09Lines;
            item.popDelay = 340; item.scrollShift = 0; item.slideDir = "top";
            item.customW = Math.min(600, Math.max(290, root.width * 0.305));
            item.customH = Math.min(184, Math.max(122, root.height * 0.175));
            item.visibleRows = 4;
        }
    }

    // BOTTOM-CENTER BIG WIDE BOOT STREAM CONSOLE (HUD-10)
    Loader {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom; anchors.bottomMargin: 10
        sourceComponent: termHudComp
        onLoaded: {
            item.panelTitle = "◈ [HUD-10] LIVE KERNEL & SERVICE BOOT STREAM";
            item.accentColor = "#6aff9c"; item.subColor = "#00f5ff";
            item.linesData = root.hud10Lines;
            item.popDelay = 1320; item.scrollShift = 1; item.slideDir = "bottom";
            item.customW = Math.min(600, Math.max(290, root.width * 0.305));
            item.customH = Math.min(184, Math.max(122, root.height * 0.175));
            item.visibleRows = 4;
        }
    }

    // Center Rotating Radar Sonar + Triple Counter-Rotating Holographic Core + Official F-Shield Emblem
    Item {
        anchors.centerIn: parent
        width: Math.min(560, Math.max(280, root.width * 0.295))
        height: 360

        Canvas {
            id: radarCone
            width: 210; height: 210
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                var grad = ctx.createRadialGradient(cx, cy, 18, cx, cy, 100);
                grad.addColorStop(0, "rgba(0, 245, 255, 0.36)");
                grad.addColorStop(1, "rgba(106, 255, 156, 0.02)");
                ctx.fillStyle = grad;
                ctx.beginPath(); ctx.moveTo(cx, cy); ctx.arc(cx, cy, 100, 0, Math.PI * 0.45); ctx.closePath(); ctx.fill();
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 2000; loops: Animation.Infinite }
        }

        Canvas {
            id: outerRing
            width: 196; height: 196
            anchors.centerIn: radarCone
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#00f5ff"; ctx.lineWidth = 3.0;
                ctx.beginPath(); ctx.arc(cx, cy, 88, 0.15, Math.PI * 1.45); ctx.stroke();
                ctx.strokeStyle = "#6aff9c"; ctx.lineWidth = 2.2;
                ctx.beginPath(); ctx.arc(cx, cy, 70, Math.PI * 0.65, Math.PI * 1.9); ctx.stroke();
            }
            RotationAnimation on rotation { from: 0; to: 360; duration: 2800; loops: Animation.Infinite }
        }

        Canvas {
            id: midRing
            width: 140; height: 140
            anchors.centerIn: radarCone
            onPaint: {
                var ctx = getContext("2d"); ctx.reset();
                var cx = width / 2, cy = height / 2;
                ctx.strokeStyle = "#ff2cf5"; ctx.lineWidth = 2.2;
                for (var i = 0; i < 6; i++) {
                    ctx.beginPath(); ctx.arc(cx, cy, 58, i * Math.PI / 3, i * Math.PI / 3 + 0.58); ctx.stroke();
                }
            }
            RotationAnimation on rotation { from: 360; to: 0; duration: 1950; loops: Animation.Infinite }
        }

        Rectangle {
            width: 78; height: 78; radius: 39
            color: "#051426"; border.color: "#00f5ff"; border.width: 2
            anchors.centerIn: radarCone
            Image {
                anchors.centerIn: parent; width: 58; height: 58
                source: "/usr/share/pixmaps/cyberdeckos-logo.png"
                fillMode: Image.PreserveAspectFit; smooth: true
            }
            SequentialAnimation on scale {
                loops: Animation.Infinite
                NumberAnimation { to: 1.09; duration: 640; easing.type: Easing.InOutSine }
                NumberAnimation { to: 0.95; duration: 640; easing.type: Easing.InOutSine }
            }
        }

        Text {
            id: titleTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: radarCone.bottom; anchors.topMargin: 8
            text: "CYBERDECK OS v3.2.1"
            color: "#eefcff"
            font.family: "JetBrains Mono"; font.pixelSize: 22; font.bold: true; font.letterSpacing: 3
        }

        Text {
            id: subTxt
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: titleTxt.bottom; anchors.topMargin: 3
            text: "NEON APEX ULTRA • 10-HUD DEFENSE & OSINT OS"
            color: "#6aff9c"
            font.family: "JetBrains Mono"; font.pixelSize: 10.5; font.bold: true
        }

        Rectangle {
            id: barTrack
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: subTxt.bottom; anchors.topMargin: 10
            width: parent.width * 0.90; height: 8; color: "#091b33"; border.color: "#00f5ff"; border.width: 1
            Rectangle {
                height: parent.height - 2; anchors.verticalCenter: parent.verticalCenter; x: 1
                width: Math.max(18, (parent.width - 2) * Math.min(1.0, Math.max(0.15, (root.stage + 1) / 6.0)))
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#00f5ff" }
                    GradientStop { position: 0.5; color: "#ff2cf5" }
                    GradientStop { position: 1.0; color: "#6aff9c" }
                }
                Behavior on width { NumberAnimation { duration: 280; easing.type: Easing.OutCubic } }
            }
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: barTrack.bottom; anchors.topMargin: 8
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            text: stageLabels[Math.min(stageLabels.length - 1, Math.max(0, root.stage))]
            color: "#38ecff"
            font.family: "JetBrains Mono"; font.pixelSize: 9.5; font.bold: true
        }
    }
}
