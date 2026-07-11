<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Certificate of Completion</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1e40af;
            --bg: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            background: linear-gradient(135deg, #e0e7ff, #f8fafc);
            font-family: 'Segoe UI', sans-serif;
        }

        .certificate-card {
            max-width: 650px;
            padding: 50px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.12);
            border-top: 8px solid var(--primary);
        }

        .certificate-title {
            font-size: 2.6rem;
            font-weight: 900;
            color: var(--primary);
        }

        .certificate-subtitle {
            color: var(--text-muted);
            letter-spacing: 1px;
            margin-bottom: 30px;
        }

        .username {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--text-dark);
        }

        .score {
            font-size: 1.3rem;
            font-weight: 600;
            margin-top: 15px;
            color: var(--text-dark);
        }

        .divider {
            width: 120px;
            height: 4px;
            background: var(--primary);
            margin: 25px auto;
            border-radius: 20px;
        }

        /* BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            padding: 12px 34px;
            font-size: 1.05rem;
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

<body class="d-flex justify-content-center align-items-center vh-100">

<div class="certificate-card text-center">
    <h1 class="certificate-title">Certificate of Completion</h1>
    <p class="certificate-subtitle">This certifies that</p>

    <div class="username">${user.name}</div>

    <div class="divider"></div>

    <p class="mt-3">
        has successfully completed the module examination
    </p>

    <div class="score">
        🎯 Score Achieved: <span class="text-primary">${score}%</span>
    </div>

    <a href="/" class="btn btn-primary mt-4">
        🏠 Go Home
    </a>
</div>

</body>
</html>
