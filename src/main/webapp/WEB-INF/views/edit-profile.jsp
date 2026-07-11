<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Edit Profile | LearnSphere</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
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
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary) !important;
        }

        .nav-link-custom {
            color: var(--text-dark);
            font-weight: 600;
            text-decoration: none;
            margin-right: 15px;
            transition: 0.3s;
        }

        .nav-link-custom:hover {
            color: var(--primary);
        }


        /* FORM CARD */
        .container {
            max-width: 500px;
        }

        .card {
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.08);
            background-color: white;
        }

        .card h3 {
            text-align: center;
            margin-bottom: 25px;
            color: var(--primary);
            font-weight: 700;
        }

        label {
            font-weight: 600;
            color: #374151;
        }

        .btn-primary {
            background-color: var(--primary);
            border: none;
            border-radius: 25px;
            padding: 10px 20px;
            width: 100%;
            font-weight: 600;
        }

        .btn-cancel {
            background-color: #e5e7eb;
            border: none;
            border-radius: 25px;
            padding: 10px 20px;
            width: 100%;
            margin-top: 10px;
            color: #374151;
        }
    </style>
</head>
<body>

<!-- EDIT PROFILE FORM -->
<div class="container">
    <div class="card mt-4">
        <h3>Edit Profile</h3>

        <form action="/profile/update" method="post">
            <div class="mb-3">
                <label for="name" class="form-label">Full Name</label>
                <input type="text" class="form-control" id="name" name="name"
                       value="${user.name}" required>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" class="form-control" id="email" name="email"
                       value="${user.email}" required readonly>
                <small class="text-muted">Email cannot be changed</small>
            </div>

            <div class="mb-3">
                <label class="form-label">Role</label>
                <select name="role" class="form-select" required>
                    <option value="STUDENT"
                        ${user.role == 'STUDENT' ? 'selected' : ''}>
                        Student
                    </option>
                    <option value="INSTRUCTOR"
                        ${user.role == 'INSTRUCTOR' ? 'selected' : ''}>
                        Instructor
                    </option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary mt-3">Save Changes</button>
            <a href="/profile" class="btn btn-cancel">Cancel</a>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
