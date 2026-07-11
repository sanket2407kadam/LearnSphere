<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Reports | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f1f5f9; font-family:'Segoe UI',sans-serif; }

        .sidebar {
            width:260px;height:100vh;position:fixed;
            background:linear-gradient(180deg,#0f172a,#020617);
            color:white;padding-top:25px;
        }

        .sidebar a {
            display:flex;gap:12px;align-items:center;
            padding:14px 25px;color:#cbd5f5;
            text-decoration:none;font-weight:600;
            border-left:4px solid transparent;
        }

        .sidebar a:hover,.sidebar a.active {
            background:rgba(255,255,255,0.08);
            color:white;border-left:4px solid #2563eb;
        }

        .content { margin-left:260px;padding:30px; }

        .stat-card {
            background:white;border-radius:18px;
            padding:22px;box-shadow:0 18px 40px rgba(0,0,0,0.08);
        }

        .stat-icon {
            font-size:28px;padding:14px;border-radius:14px;
            background:#eef2ff;color:#2563eb;
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4 class="text-center text-info">LearnSphere</h4>
    <small class="text-center d-block mb-4">Admin Panel</small>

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

<!-- CONTENT -->
<div class="content">

    <h3 class="fw-bold">📊 Platform Reports</h3>
    <p class="text-muted">Complete system overview</p>

    <!-- STATS -->
    <div class="row g-4 mt-4">

        <div class="col-md-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6>Total Courses</h6>
                        <h2 class="fw-bold">${totalCourses}</h2>
                    </div>
                    <i class="bi bi-book stat-icon"></i>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6>Total Users</h6>
                        <h2 class="fw-bold">${totalUsers}</h2>
                    </div>
                    <i class="bi bi-people stat-icon"></i>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6>Total Enrollments</h6>
                        <h2 class="fw-bold">${totalEnrollments}</h2>
                    </div>
                    <i class="bi bi-mortarboard stat-icon"></i>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="stat-card">
                <div class="d-flex justify-content-between">
                    <div>
                        <h6>Total Revenue</h6>
                        <h2 class="fw-bold">₹${totalRevenue}</h2>
                    </div>
                    <i class="bi bi-currency-rupee stat-icon"></i>
                </div>
            </div>
        </div>

    </div>

    <!-- EXTRA REPORT ACTIONS -->
    <div class="row g-4 mt-5">

        <div class="col-md-4">
            <div class="stat-card text-center">
                <h6>📥 Download Report</h6>
                <p class="text-muted">Export system report</p>
                <button class="btn btn-outline-primary btn-sm">Download PDF</button>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card text-center">
                <h6>📈 Revenue Analysis</h6>
                <p class="text-muted">Monthly income insights</p>
                <button class="btn btn-outline-success btn-sm">View Chart</button>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card text-center">
                <h6>👥 User Growth</h6>
                <p class="text-muted">Registration trends</p>
                <button class="btn btn-outline-dark btn-sm">Analyze</button>
            </div>
        </div>

    </div>

</div>

</body>
</html>
