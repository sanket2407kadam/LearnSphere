<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin | Add Course</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --dark: #0f172a;
        }

        body {
            background: #f1f5f9;
            font-family: 'Segoe UI', sans-serif;
        }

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

        .brand-box h4 {
            font-weight: 900;
            color: #60a5fa;
            margin-bottom: 0;
        }

        .brand-box small {
            opacity: 0.7;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 26px;
            color: #cbd5f5;
            text-decoration: none;
            font-weight: 600;
            transition: 0.3s;
            border-left: 4px solid transparent;
        }

        .sidebar a:hover,
        .sidebar a.active {
            background: rgba(255,255,255,0.08);
            color: white;
            border-left: 4px solid var(--primary);
        }

        .logout-btn {
            position: absolute;
            bottom: 20px;
            width: 100%;
        }

        /* CONTENT */
        .content {
            margin-left: 270px;
            padding: 35px;
        }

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
            color: var(--primary);
            font-weight: 600;
            border-radius: 30px;
            padding: 6px 14px;
        }

        .form-card {
            margin-top: 25px;
            background: white;
            border-radius: 22px;
            padding: 30px;
            box-shadow: 0 20px 50px rgba(0,0,0,0.10);
        }

        .btn-rounded {
            border-radius: 999px;
        }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <div class="brand-box">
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

<!-- CONTENT -->
<div class="content">

    <!-- HEADER -->
    <div class="header-bar mb-4">
        <div>
            <h4 class="fw-bold mb-0">Add New Course</h4>
            <small class="text-muted">Create a new course for the platform</small>
        </div>
        <span class="admin-chip">
            <i class="bi bi-plus-circle"></i> Add Course
        </span>
    </div>

    <!-- FORM -->
    <div class="form-card">
        <form action="${pageContext.request.contextPath}/admin/save-course" method="post">

            <div class="mb-3">
                <label class="form-label fw-semibold">Course Title</label>
                <input type="text" name="title" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Category</label>
                <input type="text" name="category" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Description</label>
                <textarea name="description" rows="4" class="form-control" required></textarea>
            </div>

            <div class="row">
                <div class="col-md-4 mb-3">
                    <label class="form-label fw-semibold">Price (₹)</label>
                    <input type="number" name="price" class="form-control" required>
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label fw-semibold">Duration</label>
                    <input type="text" name="duration" class="form-control" placeholder="e.g. 10 Hours">
                </div>

                <div class="col-md-4 mb-3">
                    <label class="form-label fw-semibold">Instructor</label>
                    <input type="text" name="instructor" class="form-control">
                </div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Course Image URL</label>
                <input type="text" name="imageUrl" class="form-control">
            </div>

            <div class="text-end">
                <button class="btn btn-primary btn-rounded px-4">
                    <i class="bi bi-save"></i> Save Course
                </button>
                <a href="${pageContext.request.contextPath}/admin/courses"
                   class="btn btn-secondary btn-rounded px-4 ms-2">
                    Cancel
                </a>
            </div>

        </form>
    </div>

</div>

</body>
</html>
