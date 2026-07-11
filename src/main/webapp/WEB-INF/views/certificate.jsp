<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Certificate</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { font-family:'Segoe UI', sans-serif; background:#f8fafc; display:flex; justify-content:center; align-items:center; height:100vh; }
        .certificate { border:10px solid #2563eb; padding:50px; width:800px; text-align:center; background:white; border-radius:20px; box-shadow:0 10px 25px rgba(0,0,0,0.1);}
        .certificate h1 { font-size:3rem; font-weight:900; color:#2563eb; }
        .certificate p { font-size:1.2rem; }
        .certificate .name { font-size:2rem; font-weight:700; margin:20px 0; }
        .btn-download { margin-top:30px; }
    </style>
</head>
<body>
    <div class="certificate">
        <c:if test="${not empty message}">
            <h2 class="text-danger"><c:out value="${message}" /></h2>
            <a href="/view/course/${course.id}" class="btn btn-primary mt-3">Go Back</a>
        </c:if>
        <c:if test="${empty message}">
            <h1>Certificate of Completion</h1>
            <p>This is to certify that</p>
            <div class="name"><c:out value="${user.name}" /></div>
            <p>has successfully completed the course</p>
            <h3><c:out value="${course.title}" /></h3>
            <p>on <c:out value="${date}" /></p>
            <a href="#" onclick="window.print()" class="btn btn-success btn-download">Download / Print</a>
        </c:if>
    </div>
</body>
</html>
