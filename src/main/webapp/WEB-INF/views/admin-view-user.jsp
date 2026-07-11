<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin | View User</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f1f5f9; font-family:'Segoe UI',sans-serif; }

        /* SIDEBAR */
        .sidebar {
            width: 270px;
            height: 100vh;
            position: fixed;
            background: linear-gradient(180deg, #020617, #0f172a);
            color: white;
            padding-top: 25px;
        }

        .brand-box {
            text-align: center;
            margin-bottom: 35px;
        }

        .brand-box h4 { font-weight: 900; color: #60a5fa; }

        .sidebar a {
            display: flex; align-items: center; gap: 14px;
            padding: 14px 26px; color: #cbd5f5;
            text-decoration: none; font-weight: 600;
            border-left: 4px solid transparent;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: rgba(255,255,255,0.08); color: white;
            border-left: 4px solid #2563eb;
        }

        .content { margin-left: 270px; padding: 35px; }

        .header-bar {
            background: white;
            border-radius: 18px;
            padding: 20px 30px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .admin-chip {
            background: #e0e7ff;
            color: #2563eb;
            font-weight: 600;
            border-radius: 30px;
            padding: 6px 14px;
        }

        .card-details {
            margin-top: 25px;
            border-radius: 22px;
            padding: 24px;
            background: white;
            box-shadow: 0 20px 50px rgba(0,0,0,0.10);
        }

        .btn-rounded { border-radius: 999px; }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="brand-box">
        <h4>LearnSphere</h4>
        <small>Admin Panel</small>
    </div>

    <a href="/admin/dashboard">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>
    <a href="/admin/courses">
        <i class="bi bi-book"></i> Courses
    </a>
    <a href="/admin/instructors">
        <i class="bi bi-person-badge"></i> Instructors
    </a>
    <a href="/admin/users" class="active">
        <i class="bi bi-people"></i> Users
    </a>
    <a href="/admin/support">
        <i class="bi bi-headset"></i> Support
    </a>
    <a href="/admin/payments">
        <i class="bi bi-credit-card"></i> Payments
    </a>
    <a href="/admin/reports">
        <i class="bi bi-bar-chart"></i> Reports
    </a>
    <a href="/admin/logout">
        <i class="bi bi-box-arrow-right"></i> Logout
    </a>
</div>

<!-- CONTENT -->
<div class="content">

    <div class="header-bar mb-4">
        <div>
            <h4 class="fw-bold mb-0">User Details</h4>
            <small class="text-muted">View user information</small>
        </div>
        <span class="admin-chip">
            <i class="bi bi-people"></i> USER
        </span>
    </div>

    <div class="card-details">
        <h5 class="mb-3">User Information</h5>
        <p><strong>ID:</strong> ${user.id}</p>
        <p><strong>Name:</strong> ${user.name}</p>
        <p><strong>Email:</strong> ${user.email}</p>
        <p><strong>Role:</strong> ${user.role}</p>
        <p><strong>Status:</strong> Active</p>

        <a href="/admin/users" class="btn btn-primary btn-rounded mt-3">
            <i class="bi bi-arrow-left-circle"></i> Back to Users
        </a>
    </div>

</div>

</body>
</html>
