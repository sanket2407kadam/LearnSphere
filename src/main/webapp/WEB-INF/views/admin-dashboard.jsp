<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard | LearnSphere</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        /* ================= SIDEBAR ================= */
        body {
            background: #f1f5f9;
            font-family: 'Segoe UI', sans-serif;
        }

        .sidebar {
            width: 270px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            background: linear-gradient(180deg, #020617, #0f172a);
            color: #e5e7eb;
            padding-top: 20px;
            box-shadow: 4px 0 20px rgba(0,0,0,0.25);
        }

        .sidebar-brand {
            text-align: center;
            margin-bottom: 35px;
        }

        .sidebar-brand h4 {
            color: #60a5fa;
            font-weight: 900;
            margin-bottom: 0;
        }

        .sidebar-brand small {
            color: #94a3b8;
            font-size: 13px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 26px;
            color: #cbd5f5;
            text-decoration: none;
            font-weight: 600;
            transition: 0.25s;
            border-left: 4px solid transparent;
        }

        .sidebar a i {
            font-size: 1.2rem;
            width: 22px;
            text-align: center;
        }

        .sidebar a:hover {
            background: rgba(255,255,255,0.08);
            color: #fff;
        }

        .sidebar a.active {
            background: rgba(255,255,255,0.12);
            color: #fff;
            border-left: 4px solid #3b82f6;
        }

        .sidebar-divider {
            margin: 18px 20px;
            border-top: 1px solid rgba(255,255,255,0.1);
        }

        .sidebar a.logout-link {
            color: #fca5a5;
        }

        .sidebar a.logout-link:hover {
            background: rgba(239,68,68,0.15);
            color: #fecaca;
            border-left: 4px solid #ef4444;
        }

        .logout {
            position: absolute;
            bottom: 15px;
            width: 100%;
        }

        /* ================= CONTENT ================= */
        .content {
            margin-left: 270px;
            padding: 30px;
        }

        .stat-card {
            border-radius: 22px;
            color: white;
            padding: 22px;
            text-align: center;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            transition: 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-8px) scale(1.02);
        }

        .bg-primary-gradient {
            background: linear-gradient(135deg, #2563eb, #3b82f6);
        }

        .bg-success-gradient {
            background: linear-gradient(135deg, #22c55e, #4ade80);
        }

        .bg-warning-gradient {
            background: linear-gradient(135deg, #f59e0b, #fbbf24);
        }

        .bg-danger-gradient {
            background: linear-gradient(135deg, #ef4444, #f87171);
        }

        /* Quick Action Cards */
        .quick-card {
            border-radius: 22px;
            padding: 28px;
            background: white;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            transition: 0.3s;
            text-align: center;
        }

        .quick-card:hover {
            transform: translateY(-8px);
        }

        .quick-card .quick-icon {
            font-size: 2rem;
            margin-bottom: 12px;
        }

    </style>
</head>

<body>

<!-- ================= SIDEBAR ================= -->
<div class="sidebar">

    <div class="sidebar-brand">
        <h4>LearnSphere</h4>
        <small>Admin Panel</small>
    </div>

    <a href="/admin/dashboard" class="active">
        <i class="bi bi-speedometer2"></i> Dashboard
    </a>

    <a href="/admin/courses">
        <i class="bi bi-book"></i> Courses
    </a>

    <a href="/admin/instructors">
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
                  <i class="bi bi-bar-chart"></i> Logout
              </a>



</div>

<!-- ================= CONTENT ================= -->
<div class="content">

    <h4 class="fw-bold mb-4">Welcome Admin 👋</h4>

    <!-- ================= STATS CARDS ================= -->
    <div class="row g-4 mb-5">
        <div class="col-md-3">
            <div class="stat-card bg-primary-gradient">
                <h6>Total Courses</h6>
                <h2>${totalCourses}</h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card bg-success-gradient">
                <h6>Total Users</h6>
                <h2>${totalUsers}</h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card bg-warning-gradient">
                <h6>Enrollments</h6>
                <h2>${totalEnrollments}</h2>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card bg-danger-gradient">
                <h6>Revenue</h6>
                <h2>₹${totalRevenue}</h2>
            </div>
        </div>
    </div>

    <!-- ================= QUICK ACTIONS ================= -->
    <h5 class="mb-3">Quick Actions</h5>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="quick-card">
                <div class="quick-icon">🎧</div>
                <h6>Support Tickets</h6>
                <p class="text-muted">Resolve user issues</p>
                <a href="/admin/support" class="btn btn-danger btn-sm">Open</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="quick-card">
                <div class="quick-icon">🧑‍🏫</div>
                <h6>Instructors</h6>
                <p class="text-muted">Manage instructors</p>
                <a href="/admin/instructors" class="btn btn-info btn-sm">Manage</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="quick-card">
                <div class="quick-icon">💳</div>
                <h6>Payments</h6>
                <p class="text-muted">View transactions</p>
                <a href="/admin/payments" class="btn btn-dark btn-sm">View</a>
            </div>
        </div>
    </div>

</div>

</body>
</html>
