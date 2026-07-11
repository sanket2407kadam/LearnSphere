<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Module End Exam</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f8fafc; font-family: 'Segoe UI', sans-serif; padding-top: 50px; }
        .container { max-width: 900px; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 10px 25px rgba(0,0,0,0.1); }
        .question { margin-bottom: 20px; }
    </style>
</head>
<body>

<div class="container">
    <h2 class="mb-4 text-center">Module End Exam (MCQs)</h2>

    <form action="/module/submitExam" method="post">
        <input type="hidden" name="courseId" value="${courseId}" />

        <c:forEach items="${modules}" var="m">
            <h4 class="mt-4">${m.title}</h4>

            <c:forEach items="${moduleQuizzesMap[m.id]}" var="q">
                <div class="question border p-3 rounded mb-3">
                    <label><strong>Q:</strong> ${q.question}</label>

                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="quiz_${q.id}" id="quiz_${q.id}_1" value="${q.option1}" required>
                        <label class="form-check-label" for="quiz_${q.id}_1">${q.option1}</label>
                    </div>

                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="quiz_${q.id}" id="quiz_${q.id}_2" value="${q.option2}" required>
                        <label class="form-check-label" for="quiz_${q.id}_2">${q.option2}</label>
                    </div>

                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="quiz_${q.id}" id="quiz_${q.id}_3" value="${q.option3}" required>
                        <label class="form-check-label" for="quiz_${q.id}_3">${q.option3}</label>
                    </div>

                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="quiz_${q.id}" id="quiz_${q.id}_4" value="${q.option4}" required>
                        <label class="form-check-label" for="quiz_${q.id}_4">${q.option4}</label>
                    </div>
                </div>
            </c:forEach>

        </c:forEach>

        <div class="text-center">
            <button type="submit" class="btn btn-success btn-lg mt-3">Submit Exam</button>
        </div>
    </form>
</div>

</body>
</html>
