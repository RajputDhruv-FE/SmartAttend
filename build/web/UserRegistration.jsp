<%-- 
    Document   : UserRegistration
    Created on : 26 Feb 2026, 11:43:11 am
    Author     : Dhruv Rajput
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — SmartAttend</title>
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #f0f4f8;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .page-wrapper {
            width: 100%;
            max-width: 420px;
            padding: 24px 16px;
        }
        .brand {
            text-align: center;
            margin-bottom: 28px;
        }
        .brand-icon {
            width: 56px;
            height: 56px;
            background: #2563eb;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 12px;
        }
        .brand h1 { font-size: 22px; font-weight: 700; color: #1e293b; }
        .brand p { font-size: 14px; color: #64748b; margin-top: 4px; }
        .card {
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,0.08);
            padding: 32px;
        }
        .card h2 { font-size: 18px; font-weight: 600; color: #1e293b; margin-bottom: 4px; }
        .card .subtitle { font-size: 13px; color: #64748b; margin-bottom: 24px; }
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }
        .form-group input {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
        }
        .form-group input:focus { border-color: #2563eb; background: #fff; }
        .role-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .role-option { position: relative; }
        .role-option input[type="radio"] { position: absolute; opacity: 0; width: 0; }
        .role-option label {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 14px 10px;
            border: 1.5px solid #e2e8f0;
            border-radius: 10px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            color: #374151;
            background: #f8fafc;
            text-align: center;
            margin-bottom: 0;
        }
        .role-option label .role-icon { font-size: 22px; margin-bottom: 6px; display: block; }
        .role-option input[type="radio"]:checked + label {
            border-color: #2563eb;
            background: #eff6ff;
            color: #2563eb;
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
            margin-top: 6px;
        }
        .btn-primary:hover { background: #1d4ed8; }
        .footer-link { text-align: center; margin-top: 20px; font-size: 13px; color: #64748b; }
        .footer-link a { color: #2563eb; text-decoration: none; font-weight: 600; }
        .footer-link a:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <div class="page-wrapper">
        <div class="brand">
            <div class="brand-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24">
                    <path d="M9 11l3 3L22 4M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11"
                          stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
                </svg>
            </div>
            <h1>SmartAttend</h1>
            <p>Smart Attendance Marking System</p>
        </div>
        <div class="card">
            <h2>Create Account</h2>
            <p class="subtitle">Fill in your details to get started</p>
            <form action="UserRegistration" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" placeholder="you@college.edu" required />
                </div>
                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Create a password" required />
                </div>
                <div class="form-group">
                    <label>I am a</label>
                    <div class="role-grid">
                        <div class="role-option">
                            <input type="radio" id="role-student" name="role" value="STUDENT" checked />
                            <label for="role-student">
                                <span class="role-icon">&#127891;</span>
                                Student
                            </label>
                        </div>
                        <div class="role-option">
                            <input type="radio" id="role-faculty" name="role" value="FACULTY" />
                            <label for="role-faculty">
                                <span class="role-icon">&#128104;&#8205;&#127979;</span>
                                Faculty
                            </label>
                        </div>
                    </div>
                </div>
                <button type="submit" class="btn-primary">Create Account</button>
            </form>
        </div>
        <div class="footer-link">
            Already have an account? <a href="Login">Sign in</a>
        </div>
    </div>
</body>
</html>
