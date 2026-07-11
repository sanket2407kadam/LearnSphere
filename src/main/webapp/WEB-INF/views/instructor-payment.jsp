<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Instructor Payment | LearnSphere</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" rel="stylesheet">

    <style>
        :root {
            --blue-main: #2563eb;      /* Blue logo */
            --purple-main: #7c3aed;
            --purple-dark: #5b21b6;
            --purple-light: #ede9fe;
            --bg: #f1f5f9;
            --dark: #1f2937;
        }

        body {
            background: var(--bg);
            font-family: 'Segoe UI', sans-serif;
            padding-top: 90px;
        }

        /* NAVBAR */
        .navbar {
            background: white;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }
        .navbar-brand {
            font-weight: 900;
            font-size: 1.6rem;
            color: var(--blue-main) !important; /* Blue logo */
        }

        /* HEADER */
        .header {
            background: linear-gradient(135deg, var(--purple-main), var(--purple-dark));
            color: white;
            border-radius: 20px;
            padding: 35px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 25px 50px rgba(124,58,237,0.35);
        }

        .avatar {
            width: 60px;
            height: 60px;
            background: white;
            color: var(--purple-main);
            font-size: 1.8rem;
            font-weight: 900;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* PAYMENT CARDS */
        .payment-card {
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
        }
        .payment-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 18px 45px rgba(0,0,0,0.12);
        }

        .payment-icon {
            font-size: 2.5rem;
            color: var(--purple-main);
            margin-bottom: 15px;
        }

        /* PURPLE BUTTONS */
        .btn-primary {
            background: linear-gradient(90deg, var(--purple-main), var(--purple-dark));
            border: none;
            font-weight: 600;
            border-radius: 25px;
        }
        .btn-primary:hover {
            opacity: 0.9;
        }

        .btn-outline-primary {
            color: var(--purple-main);
            border: 2px solid var(--purple-main);
            font-weight: 600;
            border-radius: 25px;
        }
        .btn-outline-primary:hover {
            background: var(--purple-main);
            color: white;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a> <!-- Blue logo -->
        <div class="d-flex align-items-center ms-auto">
            <span class="me-3 fw-semibold">${instructorName}</span>
            <a href="/logout" class="btn btn-outline-primary btn-sm">Logout</a>
        </div>
    </div>
</nav>

<div class="container">

    <!-- HEADER -->
    <div class="header">
        <div>
            <h2 class="fw-bold mb-1">Instructor Payment</h2>
            <p class="mb-0 opacity-75">View your payment statistics and earnings</p>
        </div>
        <div class="avatar">
            ${fn:substring(instructorName,0,1)}
        </div>
    </div>

    <!-- PAYMENT CARDS -->
    <div class="row g-4 mb-4">

        <div class="col-md-4">
            <div class="payment-card text-center">
                <div class="payment-icon">
                    <i class="fa-solid fa-money-bill-wave"></i>
                </div>
                <h4 class="fw-bold">₹ ${totalEarnings}</h4>
                <p class="text-muted mb-0">Total Earnings</p>
                <a href="#" class="btn btn-primary btn-sm mt-3">View Details</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="payment-card text-center">
                <div class="payment-icon">
                    <i class="fa-solid fa-hourglass-half"></i>
                </div>
                <h4 class="fw-bold">₹ ${pendingPayments}</h4>
                <p class="text-muted mb-0">Pending Payments</p>
                <a href="#" class="btn btn-outline-primary btn-sm mt-3">View Details</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="payment-card text-center">
                <div class="payment-icon">
                    <i class="fa-solid fa-hand-holding-dollar"></i>
                </div>
                <h4 class="fw-bold">₹ ${receivedPayments}</h4>
                <p class="text-muted mb-0">Received Payments</p>
                <a href="#" class="btn btn-outline-primary btn-sm mt-3">View Details</a>
            </div>
        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
