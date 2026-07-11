<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>LearnSphere | Admin Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #2563eb, #1e40af);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }

        .login-wrapper {
            width: 100%;
            max-width: 900px;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 40px 100px rgba(0,0,0,0.3);
            animation: fadeIn 0.6s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* LEFT PANEL */
        .left-panel {
            background: linear-gradient(160deg, #1e3a8a, #2563eb);
            color: white;
            padding: 50px;
        }

        .left-panel h1 {
            font-weight: 900;
        }

        .left-panel p {
            opacity: 0.9;
        }

        /* RIGHT PANEL */
        .right-panel {
            padding: 45px;
        }

        .form-control {
            border-radius: 12px;
            padding: 12px;
        }

        .btn-admin {
            background: linear-gradient(90deg, #2563eb, #7c3aed);
            border: none;
            border-radius: 30px;
            padding: 12px;
            font-weight: 600;
        }

        .btn-admin:hover {
            opacity: 0.95;
        }

        .back-link {
            font-size: 14px;
            text-decoration: none;
            color: #6b7280;
        }

        .back-link:hover {
            color: #2563eb;
        }
    </style>
</head>

<body>

<div class="login-wrapper bg-white row g-0">

    <!-- LEFT BRANDING -->
    <div class="col-md-6 left-panel d-flex flex-column justify-content-center">
        <h1>LearnSphere</h1>
        <h5 class="mt-3">Admin Control Panel</h5>
        <p class="mt-3">
            Manage courses, users, reports and platform settings securely from one place.
        </p>

        <ul class="mt-4">
            <li>✔ Secure Admin Access</li>
            <li>✔ Course Management</li>
            <li>✔ User Analytics</li>
            <li>✔ Reports & Insights</li>
        </ul>
    </div>

    <!-- RIGHT LOGIN FORM -->
    <div class="col-md-6 right-panel">

        <h4 class="fw-bold mb-4">Admin Login</h4>

        <form method="post" action="/admin/login">

            <div class="mb-3">
                <label class="form-label fw-semibold">Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-light">
                        <i class="bi bi-person"></i>
                    </span>
                    <input type="text" name="username" class="form-control">
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-light">
                        <i class="bi bi-lock"></i>
                    </span>
                    <input type="password" name="password" class="form-control">
                </div>
            </div>

            <button class="btn btn-admin w-100 text-white mt-3">
                <i class="bi bi-box-arrow-in-right"></i> Login
            </button>
        </form>

        <c:if test="${param.error != null}">
            <div class="alert alert-danger text-center mt-3 mb-0">
                ❌ Invalid admin credentials
            </div>
        </c:if>

        <div class="text-center mt-4">
            <a href="/" class="back-link">
                <i class="bi bi-arrow-left"></i> Back to Home
            </a>
        </div>

    </div>
</div>

</body>
</html>
