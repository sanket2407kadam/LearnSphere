<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Payment Receipt</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
<style>
    body {
        background: linear-gradient(135deg,#3b82f6,#2563eb);
        font-family: 'Inter', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        padding: 20px;
    }

    .card {
        background: #ffffff;
        border-radius: 25px;
        padding: 30px 25px;
        text-align: center;
        box-shadow: 0 20px 60px rgba(0,0,0,0.25);
        max-width: 520px;
        width: 100%;
        position: relative;
        overflow: hidden;
        animation: fadeIn 1s ease forwards;
    }

    .card::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        height: 6px;
        width: 100%;
        background: linear-gradient(90deg,#3b82f6,#60a5fa);
    }

    .icon {
        font-size: 3.5rem;
        margin-bottom: 15px;
        animation: bounce 1s infinite alternate;
    }

    h2 {
        color: #10b981;
        font-size: 2rem;
        margin-bottom: 10px;
    }

    p {
        font-size: 1rem;
        color: #333;
        margin: 5px 0;
    }

    .course-title {
        font-weight: 700;
        color: #1e40af;
        font-size: 1.2rem;
    }

    .receipt-table {
        width: 100%;
        margin-top: 20px;
        border-collapse: collapse;
        text-align: left;
    }

    .receipt-table tr:hover {
        background: rgba(59,130,246,0.05);
    }

    .receipt-table td {
        padding: 12px 0;
        font-size: 0.95rem;
    }

    .receipt-table td:first-child {
        font-weight: 600;
        color: #111827;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .icon-payment::before { content: "💳"; }
    .icon-amount::before { content: "💰"; }
    .icon-date::before { content: "📅"; }
    .icon-user::before { content: "👤"; }
    .icon-course::before { content: "📘"; }

    .btn {
        display: inline-block;
        margin-top: 20px;
        padding: 14px 28px;
        background: linear-gradient(90deg, #3b82f6, #60a5fa);
        color: #fff;
        text-decoration: none;
        border-radius: 12px;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 10px 30px rgba(59,130,246,0.35);
    }

    .btn:hover {
        transform: translateY(-3px) scale(1.05);
        box-shadow: 0 14px 40px rgba(59,130,246,0.5);
    }

    .btn-download {
        background: linear-gradient(90deg,#10b981,#22c55e);
        margin-left: 10px;
        box-shadow: 0 10px 30px rgba(16,185,129,0.35);
    }

    .btn-download:hover {
        transform: translateY(-3px) scale(1.05);
        box-shadow: 0 14px 40px rgba(16,185,129,0.5);
    }

    @keyframes fadeIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
    @keyframes bounce { from { transform: translateY(0); } to { transform: translateY(-10px); } }

</style>
</head>
<body>

<div class="card">
    <div class="icon">🎉</div>
    <h2>Payment Successful!</h2>
    <p>You have successfully purchased:</p>
    <p class="course-title">${courseTitle}</p>

    <table class="receipt-table">
        <tr>
            <td class="icon-payment">Payment ID:</td>
            <td class="payment-id">${paymentId}</td>
        </tr>
        <tr>
            <td class="icon-amount">Amount Paid:</td>
            <td class="amount">₹${amount}</td>
        </tr>
        <tr>
            <td class="icon-date">Payment Date:</td>
            <td class="date">${paymentDate}</td>
        </tr>
        <tr>
            <td class="icon-user">Payer Name:</td>
            <td class="date">${userName}</td>
        </tr>
        <tr>
            <td class="icon-course">Course Name:</td>
            <td class="date">${courseTitle}</td>
        </tr>
    </table>

    <div style="margin-top:20px;">
        <a href="/my-courses" class="btn">Go to My Courses</a>
        <a href="/download-receipt?paymentId=${paymentId}" class="btn btn-download">Download Receipt</a>
    </div>
</div>

</body>
</html>
