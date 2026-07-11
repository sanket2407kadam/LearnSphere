<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Support | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb; /* BLUE */
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--bg-light);
            color: var(--text-dark);
            padding-top: 90px;
        }

        /* NAVBAR */
        .navbar {
            background: white;
            padding: 18px 0;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary) !important;
        }

        .nav-link-custom {
            font-weight: 600;
            color: var(--text-dark);
            text-decoration: none;
            margin-right: 18px;
        }

        .nav-link-custom:hover {
            color: var(--primary);
        }

        /* SUPPORT CARD */
        .support-card {
            max-width: 650px;
            margin: 60px auto;
            border-radius: 16px;
            background: white;
            box-shadow: 0 20px 50px rgba(0,0,0,0.08);
        }

        .support-card h3 {
            color: var(--primary);
            font-weight: 900;
        }

        .form-label {
            font-weight: 600;
        }

        .form-control,
        .form-select {
            border-radius: 12px;
        }

        /* 🔵 SOLID BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            padding: 12px 28px;
            font-weight: 600;
            color: white;
            transition: 0.3s;
        }

        .btn-primary:hover {
            background: #1e40af; /* Darker blue */
            transform: translateY(-2px);
            color: white;
        }

        .support-link {
            color: var(--primary);
            font-weight: 600;
            text-decoration: none;
        }

        .support-link:hover {
            text-decoration: underline;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>

        <div class="ms-auto d-flex align-items-center gap-3">
            <c:if test="${sessionScope.loggedUser != null}">
                <a href="/" class="nav-link-custom">Home</a>
                <a href="/courses" class="nav-link-custom">Courses</a>
                <a href="/my-courses" class="nav-link-custom">My Learning</a>
                <a href="/aptitude-test" class="nav-link-custom fw-semibold text-primary">Aptitude Test</a>

                <div class="dropdown">
                    <span class="dropdown-toggle fw-semibold" role="button" data-bs-toggle="dropdown">
                        ${sessionScope.loggedUser.name}
                    </span>
                    <ul class="dropdown-menu dropdown-menu-end shadow">
                        <li><a class="dropdown-item" href="/profile">Profile</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="/logout">Logout</a></li>
                    </ul>
                </div>
            </c:if>
        </div>
    </div>
</nav>

<!-- SUPPORT CARD -->
<div class="support-card">
    <div class="card-body p-5">
        <h3 class="text-center mb-4">🎫 Submit a Support Ticket</h3>

        <form action="${pageContext.request.contextPath}/support/submit" method="post">
            <div class="mb-3">
                <label class="form-label">Subject</label>
                <input type="text" name="subject" class="form-control" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Category</label>
                <select name="category" class="form-select">
                    <option>Technical</option>
                    <option>Payment</option>
                    <option>Account</option>
                    <option>Course</option>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label">Description</label>
                <textarea name="description" class="form-control" rows="5" required></textarea>
            </div>

            <div class="d-grid">
                <button type="submit" class="btn btn-primary btn-lg">
                    Submit Ticket
                </button>
            </div>
        </form>

        <hr>

        <div class="text-center">
            <a href="${pageContext.request.contextPath}/support/my-tickets" class="support-link">
                📄 View My Tickets
            </a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
