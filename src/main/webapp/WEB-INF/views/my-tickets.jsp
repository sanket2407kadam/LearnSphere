<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Support Tickets | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb; /* BLUE */
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            background-color: var(--bg-light);
            font-family: 'Segoe UI', sans-serif;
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
            margin-right: 18px;
            text-decoration: none;
        }

        .nav-link-custom:hover {
            color: var(--primary);
        }

        /* HERO */
        .hero-section {
            background: rgba(37,99,235,0.08);
            padding: 120px 0 60px;
            text-align: center;
        }

        .hero-section h1 {
            font-size: 2.8rem;
            font-weight: 900;
            color: var(--primary);
        }

        .hero-section p {
            color: var(--text-muted);
            font-size: 1.2rem;
        }

        /* TICKET CARD */
        .ticket-card {
            border-left: 5px solid var(--primary);
            border-radius: 16px;
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .ticket-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.08);
        }

        .ticket-card h5 {
            font-weight: 700;
            color: var(--primary);
        }

        .status-open {
            color: #16a34a;
            font-weight: bold;
        }

        .status-closed {
            color: #dc2626;
            font-weight: bold;
        }

        /* 🔵 SOLID BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            padding: 10px 28px;
            font-weight: 600;
            color: #fff;
            transition: 0.3s;
        }

        .btn-primary:hover {
            background: #1e40af; /* Darker blue */
            transform: translateY(-2px);
            color: #fff;
        }

        .ticket-info {
            font-size: 0.9rem;
            color: var(--text-muted);
        }

        footer {
            background: white;
            border-top: 1px solid #e5e7eb;
            padding: 40px 0;
            margin-top: 60px;
            text-align: center;
            color: var(--text-muted);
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

<!-- HERO -->
<section class="hero-section">
    <div class="container">
        <h1>📄 My Support Tickets</h1>
        <p>Check the status of your tickets or raise a new one.</p>
    </div>
</section>

<!-- TICKETS LIST -->
<div class="container my-5">
    <c:if test="${empty tickets}">
        <div class="alert alert-info text-center">
            You have not raised any support tickets yet.
        </div>
    </c:if>

    <c:forEach var="ticket" items="${tickets}">
        <div class="card mb-4 ticket-card shadow-sm">
            <div class="card-body">
                <h5>${ticket.subject}</h5>
                <p>${ticket.description}</p>
                <p>
                    <strong>Status:</strong>
                    <span class="${ticket.status == 'OPEN' ? 'status-open' : 'status-closed'}">
                        ${ticket.status}
                    </span>
                </p>
                <p class="ticket-info">Ticket ID: ${ticket.id}</p>
            </div>
        </div>
    </c:forEach>

    <div class="text-center mt-4">
        <a href="${pageContext.request.contextPath}/support/new"
           class="btn btn-primary btn-lg">
            Raise New Ticket
        </a>
    </div>
</div>

<footer>
    © 2026 LearnSphere. All rights reserved.
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
