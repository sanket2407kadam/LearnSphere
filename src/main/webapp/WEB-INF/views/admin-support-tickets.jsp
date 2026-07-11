<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Admin | Support Tickets</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background:#f1f5f9; }
        .sidebar {
            width:260px;height:100vh;position:fixed;
            background:#0f172a;color:white;padding-top:25px;
        }
        .sidebar a {
            display:flex;gap:12px;align-items:center;
            padding:14px 24px;color:#cbd5f5;
            text-decoration:none;font-weight:600;
        }
        .sidebar a:hover,.sidebar a.active {
            background:#1e293b;color:white;
            border-left:4px solid #2563eb;
        }
        .content { margin-left:260px;padding:30px; }
        .badge-open { background:#dbeafe;color:#1e40af; }
        .badge-progress { background:#fef3c7;color:#92400e; }
        .badge-closed { background:#dcfce7;color:#166534; }
    </style>
</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h4 class="text-center text-info">LearnSphere</h4>
    <p class="text-center small">Admin Panel</p>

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

    <h3 class="fw-bold mb-4">🎧 Support Tickets</h3>

    <table class="table table-bordered bg-white shadow">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Subject</th>
            <th>User Email</th>
            <th>Category</th>
            <th>Status</th>
            <th>Created</th>
            <th width="200">Action</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach items="${tickets}" var="t">
            <tr>
                <td>${t.id}</td>
                <td>${t.subject}</td>
                <td>${t.userEmail}</td>
                <td>${t.category}</td>
                <td>
                    <span class="badge
                        ${t.status=='OPEN'?'badge-open':
                          t.status=='IN_PROGRESS'?'badge-progress':'badge-closed'}">
                        ${t.status}
                    </span>
                </td>
                <td>${t.createdAt}</td>
                <td>
                    <form action="/admin/update-ticket-status" method="post" class="d-flex gap-2">
                        <input type="hidden" name="id" value="${t.id}">
                        <select name="status" class="form-select form-select-sm">
                            <option ${t.status=='OPEN'?'selected':''}>OPEN</option>
                            <option ${t.status=='IN_PROGRESS'?'selected':''}>IN_PROGRESS</option>
                            <option ${t.status=='CLOSED'?'selected':''}>CLOSED</option>
                        </select>
                        <button class="btn btn-sm btn-success">Update</button>
                    </form>

                    <a href="/admin/delete-ticket/${t.id}"
                       onclick="return confirm('Delete this ticket?')"
                       class="btn btn-sm btn-danger mt-2 w-100">
                        Delete
                    </a>
                </td>
            </tr>
        </c:forEach>

        <c:if test="${empty tickets}">
            <tr>
                <td colspan="7" class="text-center text-muted py-4">
                    No support tickets found
                </td>
            </tr>
        </c:if>
        </tbody>
    </table>

</div>

</body>
</html>
