<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Login | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        :root { --primary: #2563eb; --bg-light: #f1f5f9; --text-dark: #1f2937; }
        body { background: var(--bg-light); font-family: 'Segoe UI', sans-serif; padding-top: 90px; }
        .login-card { border-radius: 18px; box-shadow: 0 20px 45px rgba(0,0,0,0.08); border: none; }
        .login-card h3 { font-weight: 800; color: var(--text-dark); }
        .form-control { border-radius: 12px; padding: 12px; }
        .btn-primary { background-color: var(--primary); border: none; border-radius: 30px; padding: 12px; font-weight: 600; }
        .btn-primary:hover { background-color: #1d4ed8; }
        .forgot-link { font-size: 0.9rem; }
    </style>
</head>
<body>

<div class="container">
    <div class="row justify-content-center mt-5">
        <div class="col-md-4">
            <div class="card login-card p-4 bg-white">
                <h3 class="text-center mb-4">Welcome Back</h3>

                <!-- Success / Error messages -->
                <c:if test="${not empty error}">
                    <div class="alert alert-danger">${error}</div>
                </c:if>
                <c:if test="${not empty success}">
                    <div class="alert alert-success">${success}</div>
                </c:if>

                <form action="/login" method="post">
                    <div class="mb-3">
                        <label class="form-label fw-semibold">Email Address</label>
                        <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Password</label>
                        <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                        <div class="text-end mt-1">
                            <a href="/forgot-password" class="text-primary forgot-link">Forgot Password?</a>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary w-100">Login</button>
                </form>

                <p class="text-center mt-4 text-muted">
                    New to LearnSphere?
                    <a href="/register" class="fw-semibold text-decoration-none">Create an account</a>
                </p>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
