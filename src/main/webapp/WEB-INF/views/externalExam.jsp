<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>External Quiz</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1e40af;
            --bg-light: #f8fafc;
        }

        body {
            background: var(--bg-light);
            font-family: 'Segoe UI', sans-serif;
        }

        h2 {
            color: var(--primary);
            font-weight: 800;
            text-align: center;
            margin-bottom: 30px;
        }

        .quiz-card {
            background: white;
            border-radius: 14px;
            padding: 20px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        /* BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            padding: 12px 36px;
            font-weight: 700;
            border-radius: 30px;
            transition: 0.3s;
        }

        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
        }
    </style>
</head>

<body class="p-4">

<h2>📝 External Quiz</h2>

<!-- Show API error if any -->
<c:if test="${not empty error}">
    <div class="alert alert-danger text-center">${error}</div>
</c:if>

<!-- Quiz form -->
<c:if test="${not empty questions}">
    <form action="${pageContext.request.contextPath}/module/submitExternalExam" method="post">

        <c:forEach var="q" items="${questions}" varStatus="status">
            <div class="quiz-card mb-4">
                <p class="fw-bold">
                    Q${status.index + 1}: ${fn:escapeXml(q.question)}
                </p>

                <c:forEach var="opt" items="${q.options}">
                    <div class="form-check mt-2">
                        <input class="form-check-input"
                               type="radio"
                               name="q_${status.index}"
                               value="${fn:escapeXml(opt)}"
                               required>
                        <label class="form-check-label">
                            ${fn:escapeXml(opt)}
                        </label>
                    </div>
                </c:forEach>

                <!-- Hidden correct answer -->
                <input type="hidden"
                       name="q_${status.index}_correct"
                       value="${fn:escapeXml(q.correct_answer)}">
            </div>
        </c:forEach>

        <div class="text-center">
            <button type="submit" class="btn btn-primary btn-lg">
                🚀 Submit Quiz
            </button>
        </div>

    </form>
</c:if>

<!-- Fallback -->
<c:if test="${empty questions && empty error}">
    <p class="text-center text-muted">
        No questions available at the moment. Please try again later.
    </p>
</c:if>

</body>
</html>
