<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Instructor Students | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #2563eb;
            --secondary: #6366f1;
            --bg: #f1f5f9;
        }

        body {
            background: var(--bg);
            font-family: 'Segoe UI', sans-serif;
            padding-top: 90px;
        }

        .navbar { background: white; box-shadow: 0 8px 30px rgba(0,0,0,0.08); }
        .navbar-brand { font-weight: 900; font-size: 1.6rem; color: var(--primary) !important; }

        .header {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
        }

        .avatar {
            width: 60px;
            height: 60px;
            background: white;
            color: var(--primary);
            font-size: 1.8rem;
            font-weight: 900;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .student-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
            transition: 0.3s;
        }
        .student-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }

        .student-avatar {
            width: 50px;
            height: 50px;
            background: var(--primary);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 900;
            font-size: 1.2rem;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>
        <div class="d-flex align-items-center ms-auto">
            <span class="me-3 fw-semibold">${instructorName}</span>
            <a href="/logout" class="btn btn-outline-danger btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container">

    <!-- HEADER -->
    <div class="header">
        <div>
            <h2 class="fw-bold mb-1">My Students</h2>
            <p class="mb-0 opacity-75">View all students enrolled in your courses</p>
        </div>
        <div class="avatar">
            ${fn:substring(instructorName,0,1)}
        </div>
    </div>

    <!-- STUDENTS LIST -->
    <div class="row g-4">
        <c:forEach var="student" items="${students}">
            <div class="col-md-4">
                <div class="student-card d-flex align-items-center gap-3">
                    <div class="student-avatar">
                        ${fn:substring(student.name,0,1)}
                    </div>
                    <div>
                        <h5 class="mb-1 fw-bold">${student.name}</h5>
                        <p class="mb-0 text-muted">${student.email}</p>
                        <p class="mb-0 text-muted">Enrolled in: ${student.courses.size()} course(s)</p>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty students}">
            <div class="col-12 text-center">
                <p class="text-muted">No students found.</p>
            </div>
        </c:if>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
