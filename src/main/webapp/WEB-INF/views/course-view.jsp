<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title><c:out value="${course.title}" /></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: #f8fafc;
            padding-top: 80px;
        }

        /* Navbar */
        .navbar { box-shadow: 0 8px 20px rgba(0,0,0,0.05); }
        .navbar-brand { font-weight: 900; color: #2563eb !important; }

        /* Sidebar */
        .sidebar {
            height: calc(100vh - 80px);
            overflow-y: auto;
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .module-btn {
            width: 100%;
            text-align: left;
            font-weight: 600;
            background: #f1f5f9;
            border: none;
            border-radius: 8px;
            margin-bottom: 5px;
            padding: 10px;
            transition: background 0.2s;
        }
        .module-btn:hover { background: #bae6fd; }

        .module-btn.active { background: #2563eb; color: white; }

        .section-buttons {
            display: none;
            margin-left: 10px;
            margin-top: 5px;
        }
        .section-buttons button { margin-bottom: 5px; }

        /* Content cards */
        .content-card {
            border-radius: 12px;
            background: white;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
            margin-bottom: 25px;
            padding: 20px;
        }

        iframe { width: 100%; border-radius: 8px; border: none; }
        .hidden-section { display: none; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top navbar-light bg-light shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>
        <div class="ms-auto d-flex gap-3">
              <a href="/" class="nav-link-custom">Home</a>
                           <a href="/my-courses" class="nav-link-custom">My Courses</a>
                        <c:if test="${not empty sessionScope.loggedUser}">
                            <div class="dropdown">
                                <span class="dropdown-toggle fw-semibold"
                                      data-bs-toggle="dropdown"
                                      role="button">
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

<div class="container-fluid">
    <div class="row g-4">

        <!-- LEFT SIDEBAR -->
        <div class="col-md-3">
            <div class="sidebar">
                <h5 class="mb-3"><c:out value="${course.title}" /></h5>

                <!-- MODULE BUTTONS -->
                <c:forEach items="${modules}" var="m" varStatus="status">
                    <button class="module-btn <c:if test='${status.first}'>active</c:if>" data-module="${m.id}">
                        <c:out value="${m.title}" />
                    </button>

                    <div class="section-buttons" id="sections-${m.id}" style="<c:if test='${status.first}'>display:block;</c:if>">
                        <button class="btn btn-outline-primary btn-sm section-btn <c:if test='${status.first}'>active</c:if>"
                                data-target="videos-${m.id}">Videos</button>
                        <button class="btn btn-outline-primary btn-sm section-btn" data-target="assignments-${m.id}">Assignments</button>
                        <button class="btn btn-outline-primary btn-sm section-btn" data-target="notes-${m.id}">Notes</button>
                        <button class="btn btn-outline-primary btn-sm section-btn" data-target="quizzes-${m.id}">Quizzes</button>
                    </div>
                </c:forEach>

                <!-- ALWAYS VISIBLE MODULE END EXAM BUTTON -->
                <div class="mt-4 d-grid">
                 <form action="/module/externalExam" method="get" class="d-grid mt-4">
                     <input type="hidden" name="courseId" value="${course.id}" />
                     <button type="submit" class="btn btn-danger btn-lg">End Module Exam</button>
                 </form>

                </div>
            </div>
        </div>

        <!-- RIGHT CONTENT -->
        <div class="col-md-9">
            <c:forEach items="${modules}" var="m" varStatus="status">
                <c:set var="videos" value="${moduleVideosMap[m.id]}" />
                <c:set var="assignments" value="${moduleAssignmentsMap[m.id]}" />
                <c:set var="notes" value="${moduleNotesMap[m.id]}" />
                <c:set var="quizzes" value="${moduleQuizzesMap[m.id]}" />

                <!-- VIDEOS -->
                <div id="videos-${m.id}" class="content-card section-content <c:if test='${status.first}'> </c:if>">
                    <c:forEach items="${videos}" var="v">
                        <h6><c:out value="${v.title}" /></h6>
                        <div class="ratio ratio-16x9 mb-3">
                            <iframe src="${v.videoUrl}" allowfullscreen></iframe>
                        </div>
                    </c:forEach>
                </div>

                <!-- ASSIGNMENTS -->
                <div id="assignments-${m.id}" class="content-card section-content hidden-section">
                    <c:forEach items="${assignments}" var="a">
                        <h6><c:out value="${a.title}" /></h6>
                        <p><c:out value="${a.description}" /></p>
                    </c:forEach>
                </div>

                <!-- NOTES -->
                <div id="notes-${m.id}" class="content-card section-content hidden-section">
                    <c:forEach items="${notes}" var="n">
                        <h6><c:out value="${n.title}" /></h6>
                        <p><c:out value="${n.content}" /></p>
                    </c:forEach>
                </div>

                <!-- QUIZZES -->
                <div id="quizzes-${m.id}" class="content-card section-content hidden-section">
                    <c:forEach items="${quizzes}" var="q">
                        <h6>Q: <c:out value="${q.question}" /></h6>
                        <p>A: <c:out value="${q.answer}" /></p>
                    </c:forEach>
                </div>

            </c:forEach>
        </div>
    </div>
</div>

<script>
    // Toggle module sections in sidebar
    const moduleButtons = document.querySelectorAll('.module-btn');
    moduleButtons.forEach(btn => {
        btn.addEventListener('click', () => {
            document.querySelectorAll('.section-buttons').forEach(sb => sb.style.display = 'none');
            document.querySelectorAll('.module-btn').forEach(b => b.classList.remove('active'));

            const moduleId = btn.getAttribute('data-module');
            btn.classList.add('active');
            document.getElementById('sections-' + moduleId).style.display = 'block';

            document.querySelectorAll('.section-content').forEach(sc => sc.classList.add('hidden-section'));
        });
    });

    // Section buttons show content
    const sectionButtons = document.querySelectorAll('.section-btn');
    sectionButtons.forEach(btn => {
        btn.addEventListener('click', () => {
            const target = btn.getAttribute('data-target');
            document.querySelectorAll('.section-content').forEach(sc => sc.classList.add('hidden-section'));
            document.getElementById(target).classList.remove('hidden-section');

            btn.parentElement.querySelectorAll('.section-btn').forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
        });
    });

    // Show first module Videos by default
    window.addEventListener('DOMContentLoaded', () => {
        const firstModule = document.querySelector('.module-btn.active');
        if(firstModule){
            const firstSection = document.querySelector('.section-buttons button.active');
            if(firstSection){
                const targetId = firstSection.getAttribute('data-target');
                document.getElementById(targetId).classList.remove('hidden-section');
            }
        }
    });
</script>

</body>
</html>
