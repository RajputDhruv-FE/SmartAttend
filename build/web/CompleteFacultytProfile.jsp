<%-- 
    Document   : CompleteFacultytProfile
    Created on : 26 Feb 2026, 2:24:04 pm
    Author     : Dhruv Rajput
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complete Faculty Profile — SmartAttend</title>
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
        .page-wrapper { width: 100%; max-width: 440px; }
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
        .form-group { margin-bottom: 16px; }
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
        .hint { font-size: 12px; color: #94a3b8; margin-top: 4px; }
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
    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="card">
            <div class="card-header">
                <div class="card-header-icon">&#128104;&#8205;&#127979;</div>
                <div>
                    <h2>Complete Your Profile</h2>
                    <p>Faculty details — one time setup</p>
                </div>
            </div>
            <form action="createFacultyProfile" method="post">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" placeholder="e.g. Prof. Rajput" required />
                </div>
                <div class="form-group">
                    <label for="abr">Abbreviation</label>
                    <input type="text" id="abr" name="abr" placeholder="e.g. DR" required />
                    <p class="hint">Short form used in timetables (2–4 letters)</p>
                </div>
                <div class="form-group">
                    <label for="dept">Department</label>
                    <select id="dept" name="dept" required>
                        <option value="">Select department</option>
                        <option value="IT">Information Technology</option>
                        <option value="CE">Computer Engineering</option>
                    </select>
                </div>
                <button type="submit" class="btn-primary">Save &amp; Continue</button>
            </form>
        </div>
    </div>
</body>
</html>
