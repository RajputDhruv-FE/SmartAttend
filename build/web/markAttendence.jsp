<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance — SmartAttend</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta charset="UTF-8">
    <script src="js/html5-qrcode.min.js"></script>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
        }
        .navbar {
            background: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 0 24px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .navbar-brand {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }
        .nav-icon {
            width: 36px;
            height: 36px;
            background: #2563eb;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .navbar-brand span { font-size: 16px; font-weight: 700; color: #1e293b; }
        .btn-back {
            padding: 7px 14px;
            background: #f1f5f9;
            color: #374151;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-back:hover { background: #e2e8f0; }
        .container {
            max-width: 460px;
            margin: 0 auto;
            padding: 28px 16px;
        }
        .page-title { font-size: 20px; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .page-sub { font-size: 14px; color: #64748b; margin-bottom: 24px; }
        .scanner-card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            padding: 28px;
            text-align: center;
        }
        .scanner-area {
            background: #f8fafc;
            border: 2px dashed #cbd5e1;
            border-radius: 12px;
            padding: 16px;
            margin-bottom: 20px;
            min-height: 260px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        #reader {
            width: 100%;
            max-width: 300px;
            margin: 0 auto;
        }
        .scanner-placeholder {
            color: #94a3b8;
            font-size: 14px;
        }
        .scanner-placeholder .placeholder-icon {
            font-size: 44px;
            margin-bottom: 10px;
        }
        .btn-scan {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 28px;
            background: #2563eb;
            color: #fff;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-scan:hover { background: #1d4ed8; }
        .btn-scan:disabled {
            background: #94a3b8;
            cursor: default;
        }
        .status-msg {
            margin-top: 16px;
            font-size: 13px;
            color: #64748b;
        }
        .instructions {
            margin-top: 24px;
            background: #eff6ff;
            border-radius: 10px;
            padding: 14px 16px;
            text-align: left;
        }
        .instructions p {
            font-size: 13px;
            font-weight: 600;
            color: #1d4ed8;
            margin-bottom: 8px;
        }
        .instructions ol {
            padding-left: 18px;
            font-size: 13px;
            color: #374151;
            line-height: 1.7;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a class="navbar-brand" href="#">
            <div class="nav-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24">
                    <path d="M9 11l3 3L22 4M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11"
                          stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
                </svg>
            </div>
            <span>SmartAttend</span>
        </a>
        <a href="StudentDashboard" class="btn-back">&#8592; Dashboard</a>
    </nav>

    <div class="container">
        <p class="page-title">Mark Attendance</p>
        <p class="page-sub">Scan the QR code shown by your faculty</p>

        <div class="scanner-card">
            <div class="scanner-area" id="scannerArea">
                <div class="scanner-placeholder" id="placeholder">
                    <div class="placeholder-icon">&#128247;</div>
                    <p>Camera preview will appear here</p>
                </div>
                <div id="reader" style="display:none;"></div>
            </div>

            <button class="btn-scan" id="startBtn" onclick="startScanner()">
                &#128247; Start Camera &amp; Scan
            </button>
            <p class="status-msg" id="statusMsg">Press the button above to activate your camera</p>

            <div class="instructions">
                <p>How to mark attendance:</p>
                <ol>
                    <li>Tap <strong>Start Camera &amp; Scan</strong></li>
                    <li>Allow camera access when prompted</li>
                    <li>Point the camera at the QR code on the projector</li>
                    <li>Hold steady — attendance is marked automatically</li>
                </ol>
            </div>
        </div>
    </div>

    <script>
        let html5QrCode;

        function startScanner() {
            if (typeof Html5Qrcode === "undefined") {
                alert("QR library not loaded. Please refresh the page.");
                return;
            }

            const btn = document.getElementById("startBtn");
            btn.disabled = true;
            btn.textContent = "Starting camera...";
            document.getElementById("statusMsg").textContent = "Requesting camera access...";

            document.getElementById("placeholder").style.display = "none";
            document.getElementById("reader").style.display = "block";

            html5QrCode = new Html5Qrcode("reader");

            Html5Qrcode.getCameras().then(devices => {
                if (devices.length > 0) {
                    btn.textContent = "&#128247; Scanning...";
                    document.getElementById("statusMsg").textContent = "Camera active — point at the QR code";

                    html5QrCode.start(
                        { facingMode: "environment" },
                        { fps: 10, qrbox: 220 },
                        function (decodedText) {
                            document.getElementById("statusMsg").textContent = "QR detected! Marking attendance...";

                            fetch("MarkAttendance", {
                                method: "POST",
                                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                                body: "qrData=" + encodeURIComponent(decodedText)
                            })
                            .then(response => response.json())
                            .then(data => {
                                alert(data.message);
                                window.location.href = "StudentDashboard";
                            });

                            html5QrCode.stop();
                        }
                    );
                } else {
                    alert("No camera found on this device.");
                    btn.disabled = false;
                    btn.textContent = "&#128247; Start Camera & Scan";
                }
            }).catch(err => {
                alert("Camera error: " + err);
                btn.disabled = false;
                btn.textContent = "&#128247; Start Camera & Scan";
                document.getElementById("statusMsg").textContent = "Camera access denied or unavailable";
            });
        }
    </script>
</body>
</html>
