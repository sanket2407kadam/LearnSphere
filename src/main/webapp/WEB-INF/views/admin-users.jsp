<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin | Users</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --dark: #020617;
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
        }

        .sidebar a {
            display: flex;
            align-items: center;
            gap: 14px;
            padding: 14px 26px;
            color: #cbd5f5;
            text-decoration: none;
            font-weight: 600;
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
            bottom: 25px;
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

        .table-card {
            margin-top: 25px;
            border-radius: 22px;
            padding: 24px;
            background: white;
            box-shadow: 0 20px 50px rgba(0,0,0,0.10);
        }

        .badge-active {
            background: #dcfce7;
            color: #166534;
            font-weight: 600;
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
            <h4 class="fw-bold mb-0">Registered Users</h4>
            <small class="text-muted">
                Total Users:
                <span class="badge bg-primary">${users.size()}</span>
            </small>
        </div>
        <span class="admin-chip">
            <i class="bi bi-people"></i> Users
        </span>
    </div>

    <!-- SEARCH -->
    <div class="mb-3">
        <input type="text" id="searchInput" class="form-control"
               placeholder="🔍 Search by name or email">
    </div>

    <!-- TABLE -->
    <div class="table-card">
        <div class="table-responsive">
            <table class="table table-hover align-middle" id="userTable">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Status</th>
                    <th width="180">Action</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach items="${users}" var="u">
                    <tr>
                        <td>${u.id}</td>
                        <td>${u.name}</td>
                        <td>${u.email}</td>
                        <td>
                            <span class="badge badge-active">Active</span>
                        </td>
                        <td>
                            <a href="/admin/users/view/${u.id}"
                               class="btn btn-sm btn-outline-primary">
                                View
                            </a>

                            <a href="/admin/users/delete/${u.id}"
                               class="btn btn-sm btn-outline-danger"
                               onclick="return confirm('Are you sure you want to delete this user?')">
                                Delete
                            </a>
                        </td>
                    </tr>
                </c:forEach>

                <c:if test="${empty users}">
                    <tr>
                        <td colspan="5" class="text-center text-muted py-4">
                            🚫 No users registered yet
                        </td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>

</div>

<!-- SEARCH SCRIPT -->
<script>
    const searchInput = document.getElementById("searchInput");
    const rows = document.querySelectorAll("#userTable tbody tr");

    searchInput.addEventListener("keyup", function () {
        const value = this.value.toLowerCase();
        rows.forEach(row => {
            row.style.display = row.textContent.toLowerCase().includes(value)
                ? "" : "none";
        });
    });
</script>

</body>
</html>
