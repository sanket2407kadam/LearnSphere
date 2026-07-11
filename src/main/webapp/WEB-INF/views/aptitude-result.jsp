<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Test Result | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1e40af;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            background: var(--bg-light);
            padding-top: 90px;
            font-family: 'Segoe UI', sans-serif;
            color: var(--text-dark);
        }

        .score-card {
            margin: 50px auto;
            padding: 40px;
            background: white;
            border-radius: 24px;
            box-shadow: 0 25px 60px rgba(0,0,0,0.12);
            max-width: 500px;
            text-align: center;
        }

        .score-header {
            font-size: 2rem;
            font-weight: 800;
            color: var(--primary);
            margin-bottom: 20px;
        }

        .score-number {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 15px;
        }

        .btn-custom {
            border-radius: 30px;
            padding: 12px 30px;
            font-weight: 700;
            transition: 0.3s;
        }

        /* BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            color: white;
        }

        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            color: white;
        }

        .btn-secondary {
            background: #e5e7eb;
            color: var(--text-dark);
            border: none;
        }

        .btn-secondary:hover {
            background: #d1d5db;
        }

        .score-text {
            font-size: 1rem;
            color: var(--text-muted);
        }
    </style>
</head>

<body>
<div class="container">
    <div class="score-card">
        <div class="score-header">🎯 Test Result</div>

        <div class="score-number">${score} / ${total}</div>

        <p class="score-text">
            You answered <strong>${score}</strong> questions correctly out of
            <strong>${total}</strong>
        </p>

        <div class="d-flex justify-content-center gap-3 mt-4 flex-wrap">
            <a href="/" class="btn btn-custom btn-primary">🏠 Back Home</a>
            <a href="/aptitude-test" class="btn btn-custom btn-secondary">🔁 Retake Test</a>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
