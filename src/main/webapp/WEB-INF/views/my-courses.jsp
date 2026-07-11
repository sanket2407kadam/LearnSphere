<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Courses | LearnSphere</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --accent: #7c3aed;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            background: var(--bg-light);
            font-family: 'Segoe UI', sans-serif;
            padding-top: 90px;
            color: var(--text-dark);
        }

        /* NAVBAR */
        .navbar {
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-weight: 900;
            font-size: 1.6rem;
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

        /* HERO */
        .hero {
            background: linear-gradient(120deg, var(--primary), var(--accent));
            color: white;
            padding: 50px;
            border-radius: 22px;
            margin-bottom: 40px;
        }

        /* COURSE CARD */
        .course-card {
            background: white;
            border-radius: 22px;
            border: none;
            display: flex;
            flex-direction: column;
            transition: transform 0.3s, box-shadow 0.3s;
            min-height: 420px;
            max-height: 420px;
            position: relative;
            overflow: hidden;
        }

        .course-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.15);
        }

        .course-card .card-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .course-title {
            font-weight: 700;
            font-size: 1.2rem;
            margin-bottom: 8px;
            min-height: 50px;
        }

        .course-desc {
            font-size: 0.9rem;
            color: var(--text-muted);
            margin-bottom: 12px;
            line-height: 1.4;
            overflow: hidden;
            flex-grow: 1;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
        }

        .course-meta {
            font-size: 0.9rem;
            margin-bottom: 16px;
        }

        .course-meta p {
            margin-bottom: 6px;
        }

        .course-badge {
            position: absolute;
            top: 16px;
            right: 16px;
            background: #22c55e;
            color: white;
            padding: 6px 12px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
        }

        /* CONTINUE LEARNING BUTTON - BLUE */
        .btn-primary {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            font-weight: 600;
            margin-top: auto;
            padding: 10px;
            color: white;
        }

        .btn-primary:hover {
            background: #1d4ed8;
        }

        /* Responsive grid */
        @media (max-width: 992px) {
            .course-card { min-height: 400px; max-height: 400px; }
        }
        @media (max-width: 768px) {
            .course-card { min-height: 360px; max-height: 360px; }
        }

        footer {
            background: white;
            border-top: 1px solid #e5e7eb;
            padding: 30px 0;
            margin-top: 80px;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>

        <div class="ms-auto d-flex align-items-center gap-3">
            <a href="/" class="nav-link-custom">Home</a>
            <a href="/courses" class="nav-link-custom">Courses</a>

            <c:if test="${not empty sessionScope.loggedUser}">
                <div class="dropdown d-flex align-items-center">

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

<!-- MAIN -->
<div class="container">

    <!-- HERO -->
    <div class="hero">
        <h2 class="fw-bold mb-2">📚 My Learning</h2>
        <p class="mb-0">All courses you have enrolled in</p>
    </div>

    <!-- EMPTY STATE -->
    <c:if test="${empty courses}">
        <div class="alert alert-info text-center">
            You have not enrolled in any courses yet.
        </div>
    </c:if>

    <!-- COURSES -->
    <div class="row g-4">
        <c:forEach items="${courses}" var="course">
            <div class="col-lg-4 col-md-6 d-flex">
                <div class="card course-card w-100 position-relative">

                    <!-- Enrolled badge -->
                    <span class="course-badge">Enrolled</span>

                    <div class="card-body d-flex flex-column">

                        <h5 class="course-title">${course.title}</h5>

                        <p class="course-desc">${course.description}</p>

                        <div class="course-meta">
                            <p><i class="bi bi-person"></i> <strong>${course.instructor}</strong></p>
                            <p><i class="bi bi-currency-rupee"></i> ${course.price}</p>
                        </div>

                        <a href="/view/course/${course.id}" class="btn btn-primary w-100 mt-auto">
                            <i class="bi bi-play-circle"></i> Continue Learning
                        </a>

                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

</div>

<!-- FOOTER -->
<footer class="text-center">
    <div class="container">
        <p class="mb-0 text-muted">© 2026 LearnSphere. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
