<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Register | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root { --primary: #2563eb; --bg-light: #f1f5f9; --text-dark: #1f2937; }
        body { background: var(--bg-light); font-family: 'Segoe UI', sans-serif; padding-top: 90px; }
        .register-card { border-radius: 18px; box-shadow: 0 20px 45px rgba(0,0,0,0.08); border: none; }
        .register-card h3 { font-weight: 800; color: var(--text-dark); }
        .form-control, .form-select { border-radius: 12px; padding: 12px; }
        .btn-primary { background-color: var(--primary); border: none; border-radius: 30px; padding: 12px; font-weight: 600; }
        .btn-primary:hover { background-color: #1d4ed8; }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center mt-5">
        <div class="col-md-5">
            <div class="card register-card p-4 bg-white">
                <h3 class="text-center mb-4">Create Your Account</h3>

                <!-- Display Success / Error Messages -->
                <c:if test="${not empty success}">
                    <div class="alert alert-success">${success}</div>
                </c:if>
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>

                <form action="/register" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Full Name</label>
                        <input type="text" name="name" class="form-control" placeholder="Enter your full name" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Password</label>
                        <input type="password" name="password" class="form-control" placeholder="Create a password" required>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Role</label>
                        <select name="role" class="form-select">
                            <option value="STUDENT">Student</option>
                            <option value="INSTRUCTOR">Instructor</option>
                        </select>
                    </div>

                    <button type="submit" class="btn btn-primary w-100">Register</button>
                </form>

                <p class="text-center mt-4 text-muted">
                    Already have an account?
                    <a href="/login" class="fw-semibold text-decoration-none">Login</a>
                </p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
