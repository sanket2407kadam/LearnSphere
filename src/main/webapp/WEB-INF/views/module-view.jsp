<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>${module.title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h3 class="fw-bold">${module.title}</h3>
    <p class="text-muted">${module.description}</p>

    <hr>

    <!-- 🎥 VIDEOS -->
    <h4>🎥 Video Lessons</h4>
    <div class="list-group mb-4">
        <a class="list-group-item list-group-item-action">
            ▶ Introduction Video
        </a>
        <a class="list-group-item list-group-item-action">
            ▶ Deep Dive Tutorial
        </a>
        <a class="list-group-item list-group-item-action">
            ▶ Practical Demo
        </a>
    </div>

    <!-- 📝 ASSIGNMENTS -->
    <h4>📝 Assignments</h4>

    <c:if test="${empty assignments}">
        <p class="text-muted">No assignments available</p>
    </c:if>

    <c:forEach items="${assignments}" var="a">
        <div class="card mb-3 shadow-sm">
            <div class="card-body">
                <h5>${a.title}</h5>
                <p>${a.description}</p>
                <span class="badge bg-warning">
                    Due: ${a.dueDate}
                </span>
            </div>
        </div>
    </c:forEach>

    <!-- 🧠 QUIZ -->
    <h4 class="mt-4">🧠 Quiz</h4>

    <c:if test="${empty quizzes}">
        <p class="text-muted">No quiz available</p>
    </c:if>

    <c:forEach items="${quizzes}" var="q">
        <div class="card mb-3">
            <div class="card-body">
                <p class="fw-semibold">Q: ${q.question}</p>

                <details>
                    <summary class="text-primary">Show Answer</summary>
                    <p class="mt-2">${q.answer}</p>
                </details>
            </div>
        </div>
    </c:forEach>

</div>

</body>
</html>
