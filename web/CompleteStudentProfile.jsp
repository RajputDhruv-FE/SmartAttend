<%-- 
    Document   : CompleteStudentProfile
    Created on : 26 Feb 2026, 1:07:46 pm
    Author     : Dhruv Rajput
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complete Profile — SmartAttend</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px 16px;
        }
        .page-wrapper { width: 100%; max-width: 480px; }
        .card {
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            padding: 32px;
        }
        .card-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 28px;
            padding-bottom: 20px;
            border-bottom: 1px solid #f1f5f9;
        }
        .card-header-icon {
            width: 44px;
            height: 44px;
            background: #eff6ff;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }
        .card-header h2 { font-size: 17px; font-weight: 700; color: #1e293b; }
        .card-header p { font-size: 13px; color: #64748b; margin-top: 2px; }
        .form-row { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; }
        .form-group { margin-bottom: 16px; }
        .form-group.full { grid-column: 1 / -1; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px 12px;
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
            margin-top: 8px;
        }
        .btn-primary:hover { background: #1d4ed8; }
        .error-msg {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13px;
            margin-top: 16px;
        }
    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="card">
            <div class="card-header">
                <div class="card-header-icon">&#127891;</div>
                <div>
                    <h2>Complete Your Profile</h2>
                    <p>Student details — one time setup</p>
                </div>
            </div>
            <form action="createProfile" method="post">
                <div class="form-row">
                    <div class="form-group full">
                        <label for="fullName">Full Name</label>
                        <input type="text" id="fullName" name="fullName" placeholder="e.g. Dhruv Rajput" required />
                    </div>
                    <div class="form-group">
                        <label for="rollNumber">Roll Number</label>
                        <input type="text" id="rollNumber" name="rollNumber" placeholder="e.g. 21IT001" required />
                    </div>
                    <div class="form-group">
                        <label for="eNumber">Enrollment Number</label>
                        <input type="text" id="eNumber" name="eNumber" placeholder="e.g. 210110107001" required />
                    </div>
                    <div class="form-group">
                        <label for="dept">Department</label>
                        <select id="dept" name="dept" required>
                            <option value="">Select department</option>
                            <option value="IT">Information Technology</option>
                            <option value="CE">Computer Engineering</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="semester">Semester</label>
                        <select id="semester" name="semester" required>
                            <option value="">Select semester</option>
                            <option value="1">Semester 1</option>
                            <option value="2">Semester 2</option>
                            <option value="3">Semester 3</option>
                            <option value="4">Semester 4</option>
                        </select>
                    </div>
                    <div class="form-group full">
                        <label for="section">Section</label>
                        <input type="text" id="section" name="section" placeholder="e.g. A" required />
                    </div>
                </div>
                <button type="submit" class="btn-primary">Save &amp; Continue</button>
            </form>
            <%
                if (request.getParameter("error") != null) {
            %>
            <div class="error-msg">Something went wrong. Please try again.</div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
