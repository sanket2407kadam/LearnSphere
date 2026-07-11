<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Instructor | LearnSphere Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f1f5f9;font-family:'Segoe UI',sans-serif; }

        .sidebar {
            width:270px;height:100vh;position:fixed;
            background:linear-gradient(180deg,#020617,#0f172a);
            color:white;padding-top:25px;
        }
        .sidebar a {
            display:flex;align-items:center;gap:14px;
            padding:14px 26px;color:#cbd5f5;text-decoration:none;font-weight:600;
            border-left:4px solid transparent;
        }
        .sidebar a:hover, .sidebar a.active {
            background: rgba(255,255,255,0.08); color:white; border-left:4px solid #2563eb;
        }

        .content { margin-left:270px;padding:35px; }
        .header-bar { background:white;border-radius:18px;padding:20px 30px;
                      box-shadow:0 12px 35px rgba(0,0,0,0.08);
                      display:flex;justify-content:space-between;align-items:center; }
        .admin-chip { background:#e0e7ff;color:#2563eb;font-weight:600;
                     border-radius:30px;padding:6px 14px; }
        .form-card { margin-top:25px;border-radius:22px;padding:24px;background:white;
                     box-shadow:0 20px 50px rgba(0,0,0,0.10); }
        .btn-rounded { border-radius:999px; }
    </style>
</head>
<body>

<div class="sidebar">
    <div class="brand-box text-center mb-4">
        <h4 style="color:#60a5fa;">LearnSphere</h4>
        <small>Admin Panel</small>
    </div>

    <a href="/admin/dashboard">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>
    <a href="/admin/courses">
        <i class="bi bi-book"></i> Courses
    </a>
    <a href="/admin/instructors" class="active">
        <i class="bi bi-person-badge"></i> Instructors
    </a>
    <a href="/admin/users">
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

<div class="content">

    <div class="header-bar mb-4">
        <div>
            <h4 class="fw-bold mb-0">Add Instructor</h4>
            <small class="text-muted">Create a new instructor account</small>
        </div>
        <span class="admin-chip">
            <i class="bi bi-plus-circle"></i> ADD
        </span>
    </div>

    <div class="form-card">
        <form action="/admin/save-instructor" method="post">
            <div class="mb-3">
                <label for="name" class="form-label">Instructor Name</label>
                <input type="text" class="form-control" id="name" name="name" required placeholder="Enter full name">
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email address</label>
                <input type="email" class="form-control" id="email" name="email" required placeholder="Enter email">
            </div>

            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" name="password" required placeholder="Enter password">
            </div>

            <button type="submit" class="btn btn-primary btn-rounded">
                <i class="bi bi-check-circle"></i> Save Instructor
            </button>
        </form>
    </div>

</div>

</body>
</html>
