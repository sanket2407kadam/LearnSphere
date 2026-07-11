<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>LearnSphere | Home</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
    body {
        background: linear-gradient(135deg, #eef2ff, #f8fafc);
    }
        :root {
            --primary: #2563eb;
            --secondary: #22c55e;
            --accent: #7c3aed;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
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

        .user-name {
            font-weight: 600;
            cursor: pointer;
        }

        /* HERO */
        .hero-section {
            background: linear-gradient(
                to right,
                rgba(37,99,235,0.08),
                rgba(34,197,94,0.08)
            );
            padding: 140px 0;
        }

        .hero-section h1 {
            font-size: 3.2rem;
            font-weight: 900;
        }

        .hero-section p {
            color: var(--text-muted);
            font-size: 1.25rem;
            max-width: 650px;
            margin: auto;
        }

        /* BUTTONS */
        .btn-primary {
            background: linear-gradient(90deg, var(--primary), var(--accent));
            border: none;
            border-radius: 30px;
            padding: 12px 28px;
            font-weight: 600;
            transition: transform 0.2s;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
        }

        .btn-outline-primary {
            border-radius: 30px;
            padding: 12px 28px;
            font-weight: 600;
        }

        /* FEATURE CARDS */
        .feature-card {
            border-radius: 22px;
            padding: 28px;
            transition: transform 0.3s, box-shadow 0.3s;
            text-align: center;
            position: relative;
            overflow: hidden;
            border: none;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 25px 60px rgba(0,0,0,0.12);
        }

        .feature-card::before {
            content: "";
            position: absolute;
            width: 120%;
            height: 120%;
            background: radial-gradient(circle at center, rgba(37,99,235,0.18), transparent 60%);
            top: -20%;
            left: -10%;
            transform: rotate(15deg);
            opacity: 0;
            transition: opacity 0.4s;
        }

        .feature-card:hover::before {
            opacity: 1;
        }

        /* COURSE CARDS */
        .course-card {
            border-radius: 22px;
            overflow: hidden;
            border: none;
            background: white;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .course-card:hover {
            transform: translateY(-12px);
            box-shadow: 0 25px 60px rgba(0,0,0,0.14);
        }

        .course-card img {
            height: 190px;
            object-fit: cover;
        }

        .course-badge {
            position: absolute;
            top: 16px;
            left: 16px;
            background: rgba(37,99,235,0.9);
            color: white;
            padding: 6px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 700;
        }

        .course-card .card-body {
            padding: 24px;
        }

        .progress-bar-custom {
            height: 10px;
            border-radius: 999px;
            background: #e5e7eb;
        }

        footer {
            background: white;
            border-top: 1px solid #e5e7eb;
            padding: 40px 0;
            margin-top: 80px;
        }
        .btn-admin {
            background: linear-gradient(90deg, #dc2626, #b91c1c);
            color: #fff !important;
            font-weight: 700;
            border-radius: 30px;
            padding: 10px 22px;
            border: none;
            box-shadow: 0 8px 20px rgba(220,38,38,0.35);
            transition: all 0.3s ease;
        }

        .btn-admin:hover {
            background: linear-gradient(90deg, #b91c1c, #991b1b);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(220,38,38,0.5);
        }

        .btn-admin::before {
            content: "🔐 ";
        }
        .btn-instructor {
            background: linear-gradient(90deg, #7c3aed, #5b21b6);
            color: #fff !important;
            font-weight: 700;
            border-radius: 30px;
            padding: 10px 22px;
            border: none;
            box-shadow: 0 8px 20px rgba(124,58,237,0.35);
            transition: all 0.3s ease;
        }

        .btn-instructor:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(124,58,237,0.5);
        }


    </style>
</head>

<body>


<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top navbar-light bg-light shadow-sm">
    <div class="container">

        <!-- BRAND -->
        <a class="navbar-brand fw-bold" href="/">LearnSphere</a>

        <div class="ms-auto d-flex align-items-center gap-3">

            <!-- ================= BEFORE LOGIN ================= -->
            <c:if test="${sessionScope.loggedUser == null}">
                <a href="/admin/login" class="btn btn-admin">Admin Login</a>
                <a href="/login" class="btn btn-outline-primary">Login</a>
                <a href="/register" class="btn btn-primary">Register</a>
            </c:if>

            <!-- ================= AFTER LOGIN ================= -->
              <c:if test="${sessionScope.loggedUser.role eq 'INSTRUCTOR'}">
                                <a href="/instructor/dashboard" class="btn btn-instructor">
                                    Instructor Dashboard
                                </a>
                            </c:if>
            <c:if test="${sessionScope.loggedUser != null}">

                <!-- COMMON LINKS -->
                <a href="/courses" class="nav-link">Courses</a>
                <a href="/my-courses" class="nav-link">My Learning</a>

                <!-- INSTRUCTOR DASHBOARD BUTTON -->


                <!-- USER DROPDOWN -->
                <div class="dropdown">
                    <span class="dropdown-toggle fw-semibold"
                          role="button"
                          data-bs-toggle="dropdown"
                          aria-expanded="false">
                        ${sessionScope.loggedUser.name}
                    </span>

                    <ul class="dropdown-menu dropdown-menu-end shadow">
                        <li>
                            <a class="dropdown-item" href="/profile">Profile</a>
                        </li>
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <a class="dropdown-item text-danger" href="/logout">
                                Logout
                            </a>
                        </li>
                    </ul>
                </div>

            </c:if>

        </div>
    </div>
</nav>

<!-- HERO -->
<section class="hero-section text-center">
    <div class="container">
        <h1>Learn skills that move your career forward</h1>
        <p class="mt-3">
            Online courses from industry experts. Learn anytime, anywhere.
        </p>

        <div class="mt-5">
            <c:if test="${sessionScope.loggedUser == null}">
                <a href="/register" class="btn btn-primary btn-lg me-3">Get Started</a>
                <a href="/login" class="btn btn-outline-primary btn-lg">Login</a>
            </c:if>

            <c:if test="${sessionScope.loggedUser != null}">
                <a href="/my-courses" class="btn btn-primary btn-lg me-3">My Courses</a>
                <a href="/courses" class="btn btn-outline-primary btn-lg">Browse Courses</a>
            </c:if>
        </div>
    </div>
</section>

<!-- DASHBOARD SECTION -->
<c:if test="${sessionScope.loggedUser != null}">
    <section class="container my-5">

        <div class="card p-4 mb-4 shadow-sm">
            <h4 class="fw-bold">👋 Welcome back, ${sessionScope.loggedUser.name}</h4>
            <p class="text-muted mb-0">Here are your latest updates and recommended courses.</p>
        </div>

        <!-- COURSE CARDS -->
        <h4 class="mb-3">Recommended Courses</h4>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card course-card position-relative">
                    <div class="course-badge">Best Seller</div>
                    <img src="https://images.unsplash.com/photo-1518770660439-4636190af475">
                    <div class="card-body">
                        <h5 class="fw-bold">Java Full Stack</h5>
                        <p class="text-muted mb-2">Spring Boot • JSP • PostgreSQL</p>
                        <div class="progress progress-bar-custom mb-2">
                            <div class="progress-bar bg-primary" role="progressbar" style="width: 40%"></div>
                        </div>
                        <a href="/courses" class="btn btn-primary btn-sm">Enroll Now</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card course-card position-relative">
                    <div class="course-badge" style="background: var(--secondary)">New</div>
                    <img src="https://images.unsplash.com/photo-1498050108023-c5249f4df085">
                    <div class="card-body">
                        <h5 class="fw-bold">Frontend Development</h5>
                        <p class="text-muted mb-2">HTML • CSS • Bootstrap</p>
                        <div class="progress progress-bar-custom mb-2">
                            <div class="progress-bar bg-success" role="progressbar" style="width: 25%"></div>
                        </div>
                        <a href="/courses" class="btn btn-primary btn-sm">Enroll Now</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card course-card position-relative">
                    <div class="course-badge" style="background: var(--accent)">Trending</div>
                    <img src="https://images.unsplash.com/photo-1555949963-aa79dcee981c">
                    <div class="card-body">
                        <h5 class="fw-bold">Backend with Spring</h5>
                        <p class="text-muted mb-2">Spring MVC • Hibernate</p>
                        <div class="progress progress-bar-custom mb-2">
                            <div class="progress-bar bg-warning" role="progressbar" style="width: 55%"></div>
                        </div>
                        <a href="/courses" class="btn btn-primary btn-sm">Enroll Now</a>
                    </div>
                </div>
            </div>
        </div>

        <!-- FEATURE CARDS -->
        <div class="row g-4 mt-4">
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">🎯 Progress</h5>
                    <p class="text-muted mt-2">Track your course completion</p>
                    <a href="#" class="btn btn-outline-primary btn-sm mt-2">View</a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">📝 Assignments</h5>
                    <p class="text-muted mt-2">View your tasks & quizzes</p>
                    <a href="#" class="btn btn-outline-primary btn-sm mt-2">Open</a>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">💬 Messages</h5>
                    <p class="text-muted mt-2">Contact your instructor</p>
                    <a href="#" class="btn btn-outline-primary btn-sm mt-2">Open</a>
                </div>
            </div>
        </div>
    </section>
</c:if>

<!-- GUEST FEATURES -->
<c:if test="${sessionScope.loggedUser == null}">
    <section class="container my-5">
        <div class="row g-4">
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">Expert Instructors</h5>
                    <p class="text-muted mt-2">Learn from industry professionals.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">Flexible Learning</h5>
                    <p class="text-muted mt-2">Learn at your own pace.</p>
                </div>
            </div>
            <div class="col-md-4">
                <div class="feature-card bg-white">
                    <h5 class="fw-bold">Career Growth</h5>
                    <p class="text-muted mt-2">Build skills for better opportunities.</p>
                </div>
            </div>
        </div>
    </section>
</c:if>

<!-- FOOTER -->
<footer>
    <div class="container text-center">
        <p class="mb-0 text-muted">
            © 2026 LearnSphere. All rights reserved.
        </p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
