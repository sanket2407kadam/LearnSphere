<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Checkout | LearnSphere</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow p-4 mx-auto" style="max-width: 500px">

        <h3 class="mb-3">Checkout</h3>

        <p><strong>Course:</strong> ${courseTitle}</p>
        <p><strong>Price:</strong> ₹ ${price}</p>

        <hr>

        <form action="/payment/process" method="post">

            <!-- ✅ REQUIRED -->
            <input type="hidden" name="courseId" value="${courseId}" />

            <h5>Select Payment Method</h5>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="method" value="COD" checked>
                <label class="form-check-label">
                    COD
                </label>
            </div>

            <div class="form-check">
                <input class="form-check-input" type="radio" name="method" value="ONLINE">
                <label class="form-check-label">
                    Online Payment
                </label>
            </div>

            <button class="btn btn-primary w-100 mt-4">
                Confirm Payment
            </button>
        </form>

    </div>
</div>

</body>
</html>
