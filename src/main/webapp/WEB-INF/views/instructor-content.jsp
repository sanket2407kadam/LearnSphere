<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Instructor Content | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-main: #2563eb;       /* Blue logo */
            --purple-main: #7c3aed;
            --purple-dark: #5b21b6;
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
            padding: 15px 0;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--blue-main) !important; /* Blue logo */
        }

        .btn-outline-primary {
            color: var(--purple-main);
            border: 2px solid var(--purple-main);
            font-weight: 600;
            border-radius: 30px;
        }

        .btn-outline-primary:hover {
            background: var(--purple-main);
            color: white;
            border-color: var(--purple-main);
        }

        .btn-primary {
            background: linear-gradient(90deg, var(--purple-main), var(--purple-dark));
            border: none;
            font-weight: 600;
            border-radius: 12px;
        }

        .btn-primary:hover {
            background: linear-gradient(90deg, var(--purple-dark), #4c1d95);
        }

        .btn-navbar {
            padding: 8px 25px;
            border-radius: 30px;
        }

        /* CARD STYLING */
        .card-custom {
            border-radius: 20px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .card-custom:hover {
            transform: translateY(-6px);
            box-shadow: 0 20px 60px rgba(0,0,0,0.12);
        }

        .card-body h5 {
            font-weight: 700;
        }

        /* SUCCESS MESSAGE */
        .alert-success {
            border-radius: 20px;
            font-weight: 600;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top navbar-light shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a> <!-- Blue logo -->
        <div class="ms-auto d-flex gap-3">
            <a href="/" class="btn btn-outline-primary btn-navbar">Home</a>
            <a href="/instructor/dashboard" class="btn btn-primary btn-navbar">Instructor Dashboard</a>
        </div>
    </div>
</nav>

<div class="container mt-5">

    <!-- SUCCESS MESSAGE -->
    <c:if test="${not empty msg}">
        <div class="alert alert-success text-center">${msg}</div>
    </c:if>

    <h3 class="mb-4 text-center">Instructor Content Management</h3>

    <!-- CREATE COURSE -->
    <div class="row g-4 mb-5">
        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Create Course</h5>
                <form action="/instructor/course/save" method="post">
                    <input name="title" class="form-control mb-2" placeholder="Course Title" required>
                    <input name="category" class="form-control mb-2" placeholder="Category" required>
                    <textarea name="description" class="form-control mb-2" placeholder="Description"></textarea>
                    <input name="duration" class="form-control mb-2" placeholder="Duration (e.g., 40 hours)" required>
                    <input name="price" type="number" class="form-control mb-2" placeholder="Price">
                    <input name="imageUrl" class="form-control mb-2" placeholder="Course Image URL" required>
                    <button class="btn btn-primary w-100">Save Course</button>
                </form>
            </div>
        </div>

        <!-- ADD MODULE -->
        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Add Module</h5>
                <form action="/instructor/module/save" method="post">
                    <select name="courseId" class="form-select mb-2" required>
                        <option disabled selected>Select Course</option>
                        <c:forEach var="course" items="${courses}">
                            <option value="${course.id}">${course.title}</option>
                        </c:forEach>
                    </select>
                    <input name="title" class="form-control mb-2" placeholder="Module Title" required>
                    <textarea name="description" class="form-control mb-2" placeholder="Module Description"></textarea>
                    <button class="btn btn-primary w-100">Save Module</button>
                </form>
            </div>
        </div>
    </div>

    <!-- ADD VIDEO & ASSIGNMENT -->
    <div class="row g-4 mb-5">
        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Add Video</h5>
                <form action="/instructor/video/add" method="post">
                    <select name="moduleId" class="form-select mb-2" required>
                        <option disabled selected>Select Module</option>
                        <c:forEach var="module" items="${modules}">
                            <option value="${module.id}">${module.title}</option>
                        </c:forEach>
                    </select>
                    <input name="title" class="form-control mb-2" placeholder="Video Title" required>
                    <input name="videoUrl" class="form-control mb-2" placeholder="YouTube Embed URL" required>
                    <button class="btn btn-primary w-100">Save Video</button>
                </form>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Add Assignment</h5>
                <form action="/instructor/assignment/add" method="post">
                    <select name="moduleId" class="form-select mb-2" required>
                        <option disabled selected>Select Module</option>
                        <c:forEach var="module" items="${modules}">
                            <option value="${module.id}">${module.title}</option>
                        </c:forEach>
                    </select>
                    <input name="title" class="form-control mb-2" placeholder="Assignment Title" required>
                    <textarea name="description" class="form-control mb-2" placeholder="Assignment Description"></textarea>
                    <button class="btn btn-primary w-100">Save Assignment</button>
                </form>
            </div>
        </div>
    </div>

    <!-- ADD QUIZ & NOTES -->
    <div class="row g-4 mb-5">
        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Add Quiz</h5>
                <form action="/instructor/quiz/add" method="post">
                    <select name="moduleId" class="form-select mb-2" required>
                        <option disabled selected>Select Module</option>
                        <c:forEach var="module" items="${modules}">
                            <option value="${module.id}">${module.title}</option>
                        </c:forEach>
                    </select>
                    <input name="question" class="form-control mb-2" placeholder="Question" required>
                    <input name="answer" class="form-control mb-2" placeholder="Answer" required>
                    <button class="btn btn-primary w-100">Save Quiz</button>
                </form>
            </div>
        </div>

        <div class="col-md-6">
            <div class="card card-custom p-4">
                <h5>Add Notes</h5>
                <form action="/instructor/notes/add" method="post">
                    <select name="moduleId" class="form-select mb-2" required>
                        <option disabled selected>Select Module</option>
                        <c:forEach var="module" items="${modules}">
                            <option value="${module.id}">${module.title}</option>
                        </c:forEach>
                    </select>
                    <input name="title" class="form-control mb-2" placeholder="Notes Title" required>
                    <textarea name="content" class="form-control mb-2" placeholder="Notes Content" required></textarea>
                    <button class="btn btn-primary w-100">Save Notes</button>
                </form>
            </div>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
