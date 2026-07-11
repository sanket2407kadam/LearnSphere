<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html>
<head>
    <title>Instructor Dashboard | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-main: #2563eb;       /* Blue logo */
            --purple-main: #7c3aed;
            --purple-dark: #5b21b6;
            --purple-light: #ede9fe;
            --bg: #f1f5f9;
            --dark: #1f2937;
        }

        body {
            background: var(--bg);
            font-family: 'Segoe UI', sans-serif;
            padding-top: 90px;
        }

        /* NAVBAR */
        .navbar {
            background: white;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }
        .navbar-brand {
            font-weight: 900;
            font-size: 1.6rem;
            color: var(--blue-main) !important; /* Blue logo */
        }

        /* HEADER */
        .dashboard-header {
            background: linear-gradient(135deg, var(--purple-main), var(--purple-dark));
            color: white;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 25px 50px rgba(124,58,237,0.35);
        }
        .avatar {
            width: 60px;
            height: 60px;
            background: white;
            color: var(--purple-main);
            font-size: 1.8rem;
            font-weight: 900;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* CARDS */
        .stat-card, .action-card {
            border-radius: 18px;
            background: white;
            padding: 25px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
        }
        .stat-card:hover, .action-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 45px rgba(0,0,0,0.12);
        }

        .stat-icon, .action-icon {
            font-size: 2.3rem;
            color: var(--purple-main);
        }

        .stat-number {
            font-size: 2.2rem;
            font-weight: 900;
            color: var(--dark);
        }

        /* PURPLE BUTTONS */
        .btn-primary {
            background: linear-gradient(90deg, var(--purple-main), var(--purple-dark));
            border: none;
            font-weight: 600;
            border-radius: 25px;
        }
        .btn-primary:hover {
            opacity: 0.9;
        }

        .btn-outline-primary {
            color: var(--purple-main);
            border: 2px solid var(--purple-main);
            font-weight: 600;
            border-radius: 25px;
        }
        .btn-outline-primary:hover {
            background: var(--purple-main);
            color: white;
        }

        .btn-outline-secondary {
            color: var(--purple-dark);
            border: 2px solid var(--purple-dark);
            font-weight: 600;
            border-radius: 25px;
        }
        .btn-outline-secondary:hover {
            background: var(--purple-dark);
            color: white;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a> <!-- Blue logo -->
        <div class="d-flex align-items-center ms-auto">
            <span class="me-3 fw-semibold">${instructorName}</span>
            <a href="/logout" class="btn btn-outline-primary btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container">

    <!-- DASHBOARD HEADER -->
    <div class="dashboard-header d-flex align-items-center justify-content-between mb-4">
        <div>
            <h2 class="fw-bold mb-1">Instructor Dashboard</h2>
            <p class="mb-0 opacity-75">Manage your courses, students & content</p>
        </div>
        <div class="avatar">
            ${fn:substring(instructorName,0,1)}
        </div>
    </div>

    <!-- STATS -->
    <div class="row g-4 mb-4">
        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2"><i class="fa-solid fa-book"></i></div>
                <div class="stat-number">${courseCount}</div>
                <p class="text-muted mb-0">My Courses</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2"><i class="fa-solid fa-users"></i></div>
                <div class="stat-number">${studentCount}</div>
                <p class="text-muted mb-0">Students</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card text-center">
                <div class="stat-icon mb-2"><i class="fa-solid fa-clipboard-check"></i></div>
                <div class="stat-number">${assignmentCount}</div>
                <p class="text-muted mb-0">Assignments</p>
            </div>
        </div>
    </div>

    <!-- ACTIONS -->
    <div class="row g-4 mb-4">
        <div class="col-md-3">
            <div class="action-card text-center">
                <div class="action-icon mb-3"><i class="fa-solid fa-wallet"></i></div>
                <h5 class="fw-bold">Payment</h5>
                <p class="text-muted">View earnings</p>
                <a href="/instructor/payment" class="btn btn-primary btn-sm">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="action-card text-center">
                <div class="action-icon mb-3"><i class="fa-solid fa-user-graduate"></i></div>
                <h5 class="fw-bold">Students</h5>
                <p class="text-muted">View enrolled students</p>
                <a href="/instructor/students" class="btn btn-outline-primary btn-sm">View</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="action-card text-center">
                <div class="action-icon mb-3"><i class="fa-solid fa-pen-to-square"></i></div>
                <h5 class="fw-bold">Edit Content</h5>
                <p class="text-muted">Edit all course content</p>
                <a href="/instructor/edit" class="btn btn-outline-primary btn-sm">Open</a>
            </div>
        </div>

        <div class="col-md-3">
            <div class="action-card text-center">
                <div class="action-icon mb-3"><i class="fa-solid fa-video"></i></div>
                <h5 class="fw-bold">Content</h5>
                <p class="text-muted">Add videos & quizzes</p>
                <a href="/instructor/content" class="btn btn-outline-secondary btn-sm">Manage</a>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
