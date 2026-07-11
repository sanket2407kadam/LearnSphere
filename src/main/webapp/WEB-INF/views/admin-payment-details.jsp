<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payment Details | Admin</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f1f5f9; font-family:'Segoe UI',sans-serif; }
        .sidebar {
            width:270px;height:100vh;position:fixed;
            background:linear-gradient(180deg,#020617,#0f172a);color:white;padding-top:25px;
        }
        .sidebar a {
            display:flex;align-items:center;gap:14px;padding:14px 26px;color:#cbd5f5;text-decoration:none;font-weight:600;
            border-left:4px solid transparent;
        }
        .sidebar a:hover, .sidebar a.active { background: rgba(255,255,255,0.08); color:white; border-left:4px solid #2563eb; }
        .content { margin-left:270px;padding:35px; }
        .header-bar { background:white;border-radius:18px;padding:20px 30px; box-shadow:0 12px 35px rgba(0,0,0,0.08); display:flex; justify-content:space-between; align-items:center; }
        .admin-chip { background:#e0e7ff;color:#2563eb;font-weight:600; border-radius:30px;padding:6px 14px; }
        .card-detail { border-radius:18px; background:white; padding:30px; box-shadow:0 20px 50px rgba(0,0,0,0.1); }
        .btn-rounded { border-radius:999px; }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="brand-box text-center mb-4">
        <h4 style="color:#60a5fa;">LearnSphere</h4>
        <small>Admin Panel</small>
    </div>

    <a href="/admin/dashboard"> <i class="bi bi-speedometer2"></i> Dashboard </a>
    <a href="/admin/courses"> <i class="bi bi-book"></i> Courses </a>
    <a href="/admin/instructors"> <i class="bi bi-person-badge"></i> Instructors </a>
    <a href="/admin/users"> <i class="bi bi-people"></i> Users </a>
    <a href="/admin/support"> <i class="bi bi-headset"></i> Support </a>
    <a href="/admin/payments" class="active"> <i class="bi bi-credit-card"></i> Payments </a>
    <a href="/admin/reports"> <i class="bi bi-bar-chart"></i> Reports </a>
    <a href="/admin/logout" class="text-danger"> <i class="bi bi-box-arrow-right"></i> Logout </a>
</div>

<!-- CONTENT -->
<div class="content">
    <div class="header-bar mb-4">
        <div>
            <h4 class="fw-bold mb-0">Payment Details</h4>
            <small class="text-muted">Transaction overview</small>
        </div>
        <span class="admin-chip"><i class="bi bi-credit-card"></i> DETAILS</span>
    </div>

    <div class="card-detail">
        <h5 class="fw-bold mb-3">Payment Information</h5>
        <table class="table table-borderless">
            <tr>
                <th>Payment ID:</th>
                <td>${payment.paymentId}</td>
            </tr>
            <tr>
                <th>User:</th>
                <td>${payment.user.name} (${payment.user.email})</td>
            </tr>
            <tr>
                <th>Course:</th>
                <td>${payment.course.title}</td>
            </tr>
            <tr>
                <th>Amount:</th>
                <td>₹${payment.amount}</td>
            </tr>
            <tr>
                <th>Payment Method:</th>
                <td>${payment.method}</td>
            </tr>
            <tr>
                <th>Status:</th>
                <td>${payment.status}</td>
            </tr>
            <tr>
                <th>Payment Date:</th>
                <td>${payment.paymentTime}</td>
            </tr>
        </table>

        <div class="mt-4">
            <a href="/admin/payments" class="btn btn-secondary btn-rounded">
                <i class="bi bi-arrow-left"></i> Back to Payments
            </a>
        </div>
    </div>
</div>

</body>
</html>
