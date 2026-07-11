<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin | Courses</title>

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

        .sidebar i {
            font-size: 1.2rem;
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

        /* HEADER */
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

        /* TABLE */
        .table-card {
            margin-top: 25px;
            border-radius: 22px;
            padding: 24px;
            background: white;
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
            <h4 class="fw-bold mb-0">Manage Courses</h4>
            <small class="text-muted">Add / View / Delete courses</small>
        </div>
        <span class="admin-chip">
            <i class="bi bi-book"></i> Courses
        </span>
    </div>

    <!-- TABLE -->
    <div class="table-card">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h5 class="fw-bold">Course List</h5>
            <a href="${pageContext.request.contextPath}/admin/add-course"
               class="btn btn-primary btn-rounded">
                <i class="bi bi-plus-circle"></i> Add Course
            </a>
        </div>

        <table class="table table-hover table-bordered align-middle">
            <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Category</th>
                <th>Instructor</th>
                <th>Price</th>
                <th>Duration</th>
                <th width="120">Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach items="${courses}" var="c">
                <tr>
                    <td>${c.id}</td>
                    <td>${c.title}</td>
                    <td>${c.category}</td>
                    <td>${c.instructor}</td>
                    <td>₹${c.price}</td>
                    <td>${c.duration}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/delete-course/${c.id}"
                           class="btn btn-danger btn-sm btn-rounded"
                           onclick="return confirm('Delete this course?')">
                            Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty courses}">
                <tr>
                    <td colspan="7" class="text-center text-muted">
                        No courses available
                    </td>
                </tr>
            </c:if>
            </tbody>
        </table>
    </div>

</div>

</body>
</html>
