<%-- 
    Document   : StudentDashboard
    Created on : 26 Feb 2026, 12:12:38 pm
    Author     : Dhruv Rajput
--%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page import="java.util.List"%>
<%@page import="model.AttendanceRecord"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard — SmartAttend</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
        }
        /* ---- Navbar ---- */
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
        .navbar-brand span {
            font-size: 16px;
            font-weight: 700;
            color: #1e293b;
        }
        .navbar-right { display: flex; align-items: center; gap: 12px; }
        .badge-role {
            background: #eff6ff;
            color: #2563eb;
            font-size: 12px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 20px;
        }
        .btn-logout {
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
        .btn-logout:hover { background: #e2e8f0; }
        /* ---- Main ---- */
        .container { max-width: 900px; margin: 0 auto; padding: 28px 16px; }
        .page-title { font-size: 20px; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .page-sub { font-size: 14px; color: #64748b; margin-bottom: 24px; }
        /* ---- Mark Attendance Card ---- */
        .cta-card {
            background: #2563eb;
            border-radius: 14px;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 12px;
        }
        .cta-card .cta-text h3 { font-size: 16px; font-weight: 700; color: #fff; }
        .cta-card .cta-text p { font-size: 13px; color: #bfdbfe; margin-top: 2px; }
        .btn-cta {
            padding: 10px 20px;
            background: #fff;
            color: #2563eb;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
        }
        .btn-cta:hover { background: #eff6ff; }
        /* ---- Attendance Table Card ---- */
        .card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
                 overflow-x: auto;
        }
        .card-head {
            padding: 16px 20px;
            border-bottom: 1px solid #f1f5f9;
        }
        .card-head h3 { font-size: 15px; font-weight: 600; color: #1e293b; }
        table {
            width: 100%;
            border-collapse: collapse;
       
            
        }
        thead th {
            background: #f8fafc;
            padding: 11px 20px;
            text-align: left;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid #f1f5f9;
        }
        tbody tr { border-bottom: 1px solid #f8fafc; }
        tbody tr:last-child { border-bottom: none; }
        tbody td {
            padding: 13px 20px;
            font-size: 14px;
            color: #374151;
        }
        tbody tr:hover { background: #f8fafc; }
        .subject-name { font-weight: 600; color: #1e293b; }
        .pct-badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 700;
        }
        .pct-good { background: #dcfce7; color: #16a34a; }
        .pct-warn { background: #fef9c3; color: #ca8a04; }
        .pct-bad  { background: #fee2e2; color: #dc2626; }
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #94a3b8;
            font-size: 14px;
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
        <div class="navbar-right">
            <span class="badge-role">Student</span>
            <a href="Logout" class="btn-logout">Logout</a>
        </div>
    </nav>

    <div class="container">
        <p class="page-title">My Dashboard</p>
        <p class="page-sub">Track your attendance across all subjects</p>

        <div class="cta-card">
            <div class="cta-text">
                <h3>Mark Your Attendance</h3>
                <p>Scan the QR code shown by your faculty</p>
            </div>
            <a href="MarkAttendance" class="btn-cta">&#128247; Scan QR Code</a>
        </div>

        <div class="card">
            <div class="card-head">
                <h3>Attendance Summary</h3>
            </div>
            <table>
                <thead>
                    <tr>
                        <th>Subject</th>
                        <th>Total Lectures</th>
                        <th>Present</th>
                        <th>Percentage</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="s" items="${subjectAttendance}">
                        <tr>
                            <td class="subject-name">${s.subjectName}</td>
                            <td>${s.totalLectures}</td>
                            <td>${s.presentCount}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${s.percentage >= 75}">
                                        <span class="pct-badge pct-good">${s.percentage}%</span>
                                    </c:when>
                                    <c:when test="${s.percentage >= 60}">
                                        <span class="pct-badge pct-warn">${s.percentage}%</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="pct-badge pct-bad">${s.percentage}%</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty subjectAttendance}">
                        <tr>
                            <td colspan="4" class="empty-state">No attendance records found yet.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
