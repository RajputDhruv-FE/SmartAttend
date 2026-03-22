<%-- 
    Document   : FacultyDashboard
    Created on : 26 Feb 2026, 12:13:26 pm
    Author     : Dhruv Rajput
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Dashboard — SmartAttend</title>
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
        .navbar-right { display: flex; align-items: center; gap: 12px; }
        .badge-role {
            background: #f0fdf4;
            color: #16a34a;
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
        .container { max-width: 900px; margin: 0 auto; padding: 28px 16px; }
        .page-title { font-size: 20px; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .page-sub { font-size: 14px; color: #64748b; margin-bottom: 28px; }
        .quick-actions { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 16px; }
        .action-card {
            background: #fff;
            border-radius: 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.06);
            padding: 24px;
            text-decoration: none;
            display: flex;
            align-items: flex-start;
            gap: 14px;
            border: 1.5px solid transparent;
        }
        .action-card:hover { border-color: #2563eb; }
        .action-icon {
            width: 46px;
            height: 46px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }
        .icon-blue { background: #eff6ff; }
        .icon-green { background: #f0fdf4; }
        .action-info h3 { font-size: 15px; font-weight: 700; color: #1e293b; margin-bottom: 4px; }
        .action-info p { font-size: 13px; color: #64748b; line-height: 1.4; }
        .section-title { font-size: 15px; font-weight: 600; color: #1e293b; margin: 32px 0 14px; }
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
            <span class="badge-role">Faculty</span>
            <a href="Logout" class="btn-logout">Logout</a>
        </div>
    </nav>

    <div class="container">
        <p class="page-title">Faculty Dashboard</p>
        <p class="page-sub">Manage your sessions and track student attendance</p>

        <p class="section-title">Quick Actions</p>
        <div class="quick-actions">
            <a href="CreateSession" class="action-card">
                <div class="action-icon icon-blue">&#128203;</div>
                <div class="action-info">
                    <h3>Create Session</h3>
                    <p>Generate a QR code for your class session</p>
                </div>
            </a>
        </div>
    </div>
</body>
</html>
