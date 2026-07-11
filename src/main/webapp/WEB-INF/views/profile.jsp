<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>My Profile | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb; /* BLUE */
            --accent: #2563eb;  /* BLUE */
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
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary) !important;
        }

        .nav-link {
            color: var(--text-dark) !important;
            font-weight: 600;
            transition: 0.3s;
        }

        .nav-link:hover {
            color: var(--primary) !important;
        }

        .profile-header {
            background: linear-gradient(
                to right,
                rgba(37,99,235,0.12),
                rgba(37,99,235,0.12)
            );
            padding: 60px 0;
            text-align: center;
        }

        .profile-card {
            border-radius: 24px;
            border: none;
            box-shadow: 0 25px 60px rgba(0,0,0,0.12);
            overflow: hidden;
        }

        /* Profile avatar - BLUE */
        .profile-avatar {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: var(--primary);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            font-weight: 800;
            margin: -45px auto 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.25);
        }

        .info-label {
            font-size: 13px;
            color: var(--text-muted);
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* BUTTONS - BLUE */
        .btn-primary {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            padding: 10px 26px;
            font-weight: 600;
            color: white;
            transition: 0.3s;
        }

        .btn-primary:hover {
            background: #1e40af; /* Darker blue */
            color: white;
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

<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>
        <div class="ms-auto d-flex align-items-center gap-3">
                      <a href="/" class="nav-link">Home</a>
            <a href="/courses" class="nav-link">Courses</a>
            <a href="/my-courses" class="nav-link">My Learning</a>
            <a href="/aptitude-test" class="nav-link fw-semibold text-primary">Aptitude Test</a>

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
        </div>
    </div>
</nav>

<section class="profile-header">
    <h2 class="fw-bold">My Profile</h2>
    <p class="text-muted">Manage your LearnSphere account and settings</p>
</section>

<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card profile-card mt-4">
                <div class="card-body text-center pt-5">

                    <div class="profile-avatar">
                        ${fn:substring(sessionScope.loggedUser.name, 0, 1)}
                    </div>

                    <h4 class="fw-bold mt-3">${user.name}</h4>
                    <p class="text-muted mb-4">${user.role}</p>

                    <div class="row text-start px-4">
                        <div class="col-12 mb-3">
                            <div class="info-label">Email</div>
                            <div class="fw-semibold">${user.email}</div>
                        </div>

                        <div class="col-12 mb-3">
                            <div class="info-label">Role</div>
                            <div class="fw-semibold">${user.role}</div>
                        </div>

                        <div class="col-12 mb-3">
                            <div class="info-label">Enrolled Courses</div>
                            <div class="fw-semibold">${user.courses.size()}</div>
                        </div>
                    </div>

                    <div class="d-flex justify-content-center gap-3 mt-4 flex-wrap">
                        <a href="/profile/edit" class="btn btn-primary">✏️ Edit Profile</a>
                        <a href="/support" class="btn btn-primary">🛠 Support</a>
                        <a href="/" class="btn btn-primary">🏠 Back Home</a>
                    </div>

                </div>
            </div>

        </div>
    </div>
</div>

<footer>
    <div class="container text-center">
        <p class="mb-0 text-muted">© 2026 LearnSphere. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
