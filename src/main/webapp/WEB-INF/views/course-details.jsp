<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>${course.title} | LearnSphere</title>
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
            font-family: 'Segoe UI', sans-serif;
            background: var(--bg-light);
            padding-top: 90px;
        }

        /* Navbar */
        .navbar {
            background: white;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary) !important;
        }

        /* BLUE BUTTON */
        .btn-primary {
            background: var(--primary);
            border: none;
            border-radius: 30px;
            color: white;
            font-weight: 600;
            padding: 10px 26px;
            transition: 0.3s;
        }

        .btn-primary:hover {
            background: var(--primary-dark);
            transform: translateY(-2px);
            color: white;
        }

        /* Course Header */
        .course-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .course-header h2 {
            font-size: 2.5rem;
        }

        .course-header p {
            font-size: 1rem;
        }

        /* Course Card */
        .course-card {
            display: flex;
            flex-direction: row;
            background: white;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.08);
            gap: 30px;
        }

        .course-img {
            flex: 1;
            max-width: 400px;
            height: 300px;
            object-fit: cover;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .course-info {
            flex: 2;
        }

        .course-info h3 {
            font-size: 1.8rem;
            margin-bottom: 15px;
        }

        .course-info p {
            font-size: 1rem;
            color: var(--text-muted);
        }

        .course-info span.badge {
            font-size: 1rem;
            padding: 10px 15px;
            border-radius: 20px;
        }

        /* Action Buttons */
        .action-btns {
            margin-top: 25px;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        @media (max-width: 992px) {
            .course-card {
                flex-direction: column;
                align-items: center;
                text-align: center;
            }

            .course-img {
                max-width: 100%;
                height: auto;
            }

            .course-info {
                flex: unset;
            }
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>
        <div class="ms-auto">
            <a href="/courses" class="btn btn-primary">Back to Courses</a>
        </div>
    </div>
</nav>

<!-- Course Details -->
<section class="container my-5">
    <div class="course-header">
        <h2 class="fw-bold">${course.title}</h2>
        <p class="text-muted">${course.description}</p>
        <span class="badge bg-primary">₹ ${course.price}</span>
    </div>

    <div class="course-card">
        <!-- Course Image -->
        <img src="${course.imageUrl}" class="course-img" alt="${course.title} Image">

        <!-- Course Info -->
        <div class="course-info">
            <h3>${course.title}</h3>
            <p><strong>Instructor:</strong> ${course.instructor}</p>
            <p><strong>Category:</strong> ${course.category}</p>
            <p><strong>Duration:</strong> ${course.duration}</p>
            <p><strong>Description:</strong> ${course.description}</p>

            <!-- Action Buttons -->
            <div class="action-btns">
                <c:choose>
                    <c:when test="${sessionScope.loggedUser == null}">
                        <a href="/login" class="btn btn-primary">Login to Enroll</a>
                    </c:when>
                    <c:otherwise>
                        <form action="/payment" method="get">
                            <input type="hidden" name="courseId" value="${course.id}">
                            <button type="submit" class="btn btn-primary">Buy Now</button>
                        </form>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
