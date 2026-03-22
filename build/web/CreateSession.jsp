<%-- 
    Document   : CreateSession
    Created on : 27 Feb 2026, 11:35:50 am
    Author     : Dhruv Rajput
--%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Session — SmartAttend</title>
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
            max-width: 600px;
            margin: 0 auto;
            padding: 28px 16px;
        }
        .page-title { font-size: 20px; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .page-sub { font-size: 14px; color: #64748b; margin-bottom: 24px; }
        .card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            padding: 28px;
            margin-bottom: 20px;
        }
        .card h3 { font-size: 15px; font-weight: 600; color: #1e293b; margin-bottom: 20px; }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
        }
        .form-group input:focus,
        .form-group select:focus {
            border-color: #2563eb;
            background: #fff;
        }
        .btn-primary {
            width: 100%;
            padding: 11px;
            background: #2563eb;
            color: #fff;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-primary:hover { background: #1d4ed8; }
        /* QR Section */
        .qr-card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            padding: 28px;
            text-align: center;
            display: none;
        }
        .qr-card.visible { display: block; }
        .qr-card h3 { font-size: 15px; font-weight: 600; color: #1e293b; margin-bottom: 6px; }
        .qr-card p { font-size: 13px; color: #64748b; margin-bottom: 20px; }
        .qr-wrapper {
            display: inline-block;
            padding: 12px;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            background: #fff;
        }
        .qr-wrapper img { display: block; border-radius: 6px; }
        .refresh-note {
            margin-top: 14px;
            font-size: 12px;
            color: #94a3b8;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }
        .status-dot {
            width: 8px;
            height: 8px;
            background: #22c55e;
            border-radius: 50%;
            display: inline-block;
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
        <a href="FacultyDashboard" class="btn-back">&#8592; Dashboard</a>
    </nav>

    <div class="container">
        <p class="page-title">Create Session</p>
        <p class="page-sub">Start a new attendance session and display the QR code</p>

        <div class="card">
            <h3>Session Details</h3>
            <form id="createSessionForm">
                <div class="form-group">
                    <label for="faculty_subject_id">Subject</label>
                    <select name="faculty_subject_id" id="faculty_subject_id">
                        <c:forEach var="s" items="${subjects}">
                            <option value="${s.facultySubjectId}">
                                ${s.subjectName} (Sem ${s.semester})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label for="topic">Topic / Lecture Title</label>
                    <input type="text" name="topic" id="topic" placeholder="e.g. Introduction to OOP" required />
                </div>
                <button type="submit" class="btn-primary">&#128203; Create Session &amp; Generate QR</button>
            </form>
        </div>

        <div class="qr-card" id="qrCard">
            <h3>Session Active</h3>
            <p>Students can scan this QR code to mark attendance. Refreshes every 10 seconds.</p>
            <div class="qr-wrapper">
                <div id="qr"></div>
            </div>
            <p class="refresh-note">
                <span class="status-dot"></span> Auto-refreshing every 10 seconds
            </p>
        </div>
    </div>

    <script>
        document.getElementById("createSessionForm").addEventListener("submit", function (event) {
            event.preventDefault();
            const faculty_subject_id = document.getElementById("faculty_subject_id").value;
            const topic = document.getElementById("topic").value;

            const params = new URLSearchParams();
            params.append("faculty_subject_id", faculty_subject_id);
            params.append("topic", topic);

            fetch("CreateSession", {
                method: "POST",
                headers: { "Content-Type": "application/x-www-form-urlencoded" },
                body: params.toString()
            }).then(res => res.json())
              .then(data => {
                if (data.status === "success") {
                    document.getElementById("qrCard").classList.add("visible");
                    startQRRefresh(data.sessionCode);
                } else {
                    alert("Session creation failed!");
                }
              })
              .catch(error => console.error(error));
        });

        let qrInterval;

        function startQRRefresh(sessionCode) {
            generateQR(sessionCode);
            qrInterval = setInterval(() => { generateQR(sessionCode); }, 10000);
        }

        function generateQR(sessionCode) {
            fetch("CreateQRCode?sessionCode=" + sessionCode)
                .then(res => res.json())
                .then(data => {
                    if (data.status === "success") {
                        document.getElementById("qr").innerHTML =
                            `<img src="https://api.qrserver.com/v1/create-qr-code/?size=220x220&data=` + data.code + `" alt="QR Code">`;
                    }
                })
                .catch(err => console.error(err));
        }
    </script>
</body>
</html>
