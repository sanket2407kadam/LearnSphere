<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Courses | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<div class="container mt-5">
    <h3>My Courses</h3>
    <a href="/instructor/course/add" class="btn btn-success mb-3">+ Add New Course</a>

    <table class="table table-striped">
        <thead>
            <tr>
                <th>Title</th>
                <th>Category</th>
                <th>Price</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="course" items="${courses}">
                <tr>
                    <td>${course.title}</td>
                    <td>${course.category}</td>
                    <td>${course.price}</td>
                    <td>
                        <a href="/instructor/course/edit/${course.id}" class="btn btn-primary btn-sm">Edit</a>
                        <a href="/instructor/course/delete/${course.id}" class="btn btn-danger btn-sm">Delete</a>
                        <a href="/instructor/course/students/${course.id}" class="btn btn-info btn-sm">Students</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
