<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Content | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-logo: #2563eb;       /* Blue logo */
            --purple: #7c3aed;
            --purple-dark: #6d28d9;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
        }

        body {
            background-color: var(--bg-light);
            font-family: 'Segoe UI', sans-serif;
            padding-top: 90px;
        }

        /* NAVBAR */
        .navbar {
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
            padding: 15px 0;
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--blue-logo) !important; /* Blue logo */
        }

        /* GRADIENT PURPLE BUTTONS */
        .btn-purple {
            background: linear-gradient(135deg, var(--purple), var(--purple-dark));
            border: none;
            color: #fff;
            font-weight: 600;
            padding: 8px 20px;
            border-radius: 25px;
            transition: all 0.3s ease;
        }
        .btn-purple:hover {
            opacity: 0.9;
            transform: translateY(-1px);
            color: #fff;
        }

        /* FORM CARDS */
        .card-custom {
            border-radius: 20px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
            margin-bottom: 20px;
            padding: 25px;
            transition: transform 0.3s, box-shadow 0.3s;
        }
        .card-custom:hover {
            transform: translateY(-4px);
            box-shadow: 0 18px 50px rgba(0,0,0,0.12);
        }

        .alert-success {
            border-radius: 20px;
            font-weight: 600;
        }
        .alert-info {
            border-radius: 20px;
        }

        h3 {
            color: var(--text-dark);
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top navbar-light shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a> <!-- Blue logo -->
        <div class="ms-auto d-flex gap-2">
            <a href="/" class="btn btn-purple btn-sm">Home</a>
            <a href="/instructor/dashboard" class="btn btn-purple btn-sm">Instructor Dashboard</a>
        </div>
    </div>
</nav>

<div class="container mt-5">

    <c:if test="${not empty msg}">
        <div class="alert alert-success text-center">${msg}</div>
    </c:if>

    <c:if test="${empty editCourse && empty editModule && empty editVideo && empty editAssignment && empty editQuiz && empty editNotes}">
        <div class="alert alert-info text-center">
            Select something to edit from Instructor Dashboard
        </div>
    </c:if>

    <!-- ================= COURSE ================= -->
    <c:if test="${not empty editCourse}">
        <form action="/instructor/edit/course" method="post" class="card-custom">
            <h5>Edit Course</h5>
            <input type="hidden" name="id" value="${editCourse.id}">
            <input name="title" class="form-control mb-2" value="${editCourse.title}">
            <input name="category" class="form-control mb-2" value="${editCourse.category}">
            <textarea name="description" class="form-control mb-2">${editCourse.description}</textarea>
            <input name="duration" class="form-control mb-2" value="${editCourse.duration}">
            <input name="price" class="form-control mb-2" value="${editCourse.price}">
            <input name="imageUrl" class="form-control mb-2" value="${editCourse.imageUrl}">
            <button class="btn btn-purple w-100">Update Course</button>
        </form>
    </c:if>

    <!-- ================= MODULE ================= -->
    <c:if test="${not empty editModule}">
        <form action="/instructor/edit/module" method="post" class="card-custom">
            <h5>Edit Module</h5>
            <input type="hidden" name="id" value="${editModule.id}">
            <select name="courseId" class="form-select mb-2">
                <c:forEach items="${courses}" var="c">
                    <option value="${c.id}" ${c.id==editModule.course.id?'selected':''}>${c.title}</option>
                </c:forEach>
            </select>
            <input name="title" class="form-control mb-2" value="${editModule.title}">
            <textarea name="description" class="form-control mb-2">${editModule.description}</textarea>
            <button class="btn btn-purple w-100">Update Module</button>
        </form>
    </c:if>

    <!-- ================= VIDEO ================= -->
    <c:if test="${not empty editVideo}">
        <form action="/instructor/edit/video" method="post" class="card-custom">
            <h5>Edit Video</h5>
            <input type="hidden" name="id" value="${editVideo.id}">
            <select name="moduleId" class="form-select mb-2">
                <c:forEach items="${modules}" var="m">
                    <option value="${m.id}" ${m.id==editVideo.module.id?'selected':''}>${m.title}</option>
                </c:forEach>
            </select>
            <input name="title" class="form-control mb-2" value="${editVideo.title}">
            <input name="videoUrl" class="form-control mb-2" value="${editVideo.videoUrl}">
            <button class="btn btn-purple w-100">Update Video</button>
        </form>
    </c:if>

    <!-- ================= ASSIGNMENT ================= -->
    <c:if test="${not empty editAssignment}">
        <form action="/instructor/edit/assignment" method="post" class="card-custom">
            <h5>Edit Assignment</h5>
            <input type="hidden" name="id" value="${editAssignment.id}">
            <select name="moduleId" class="form-select mb-2">
                <c:forEach items="${modules}" var="m">
                    <option value="${m.id}" ${m.id==editAssignment.module.id?'selected':''}>${m.title}</option>
                </c:forEach>
            </select>
            <input name="title" class="form-control mb-2" value="${editAssignment.title}">
            <textarea name="description" class="form-control mb-2">${editAssignment.description}</textarea>
            <button class="btn btn-purple w-100">Update Assignment</button>
        </form>
    </c:if>

    <!-- ================= QUIZ ================= -->
    <c:if test="${not empty editQuiz}">
        <form action="/instructor/edit/quiz" method="post" class="card-custom">
            <h5>Edit Quiz</h5>
            <input type="hidden" name="id" value="${editQuiz.id}">
            <select name="moduleId" class="form-select mb-2">
                <c:forEach items="${modules}" var="m">
                    <option value="${m.id}" ${m.id==editQuiz.module.id?'selected':''}>${m.title}</option>
                </c:forEach>
            </select>
            <input name="question" class="form-control mb-2" value="${editQuiz.question}">
            <input name="answer" class="form-control mb-2" value="${editQuiz.answer}">
            <button class="btn btn-purple w-100">Update Quiz</button>
        </form>
    </c:if>

    <!-- ================= NOTES ================= -->
    <c:if test="${not empty editNotes}">
        <form action="/instructor/edit/notes" method="post" class="card-custom">
            <h5>Edit Notes</h5>
            <input type="hidden" name="id" value="${editNotes.id}">
            <select name="moduleId" class="form-select mb-2">
                <c:forEach items="${modules}" var="m">
                    <option value="${m.id}" ${m.id==editNotes.module.id?'selected':''}>${m.title}</option>
                </c:forEach>
            </select>
            <input name="title" class="form-control mb-2" value="${editNotes.title}">
            <textarea name="content" class="form-control mb-2">${editNotes.content}</textarea>
            <button class="btn btn-purple w-100">Update Notes</button>
        </form>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
