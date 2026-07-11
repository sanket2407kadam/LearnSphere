<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>LearnSphere | Courses</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        :root {
            --primary: #2563eb;
            --bg-light: #f8fafc;
            --text-dark: #1f2937;
            --text-muted: #6b7280;
        }

        body {
            font-family: 'Segoe UI', sans-serif;
            background-color: var(--bg-light);
            padding-top: 90px;  /* navbar height spacing */
        }

        .navbar {
            background: white;
            padding: 18px 0;
            box-shadow: 0 8px 25px rgba(0,0,0,0.05);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 900;
            color: var(--primary) !important;
        }

        .nav-link-custom {
            font-weight: 600;
            color: var(--text-dark);
            text-decoration: none;
            margin-right: 18px;
        }

        .nav-link-custom:hover {
            color: var(--primary);
        }

        .course-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 40px rgba(0,0,0,0.08);
            transition: 0.3s;
        }

        .course-card:hover {
            transform: translateY(-8px);
        }

        .course-img {
            height: 170px;
            object-fit: cover;
        }

        .course-body {
            padding: 20px;
        }

        footer {
            background: white;
            border-top: 1px solid #e5e7eb;
            padding: 40px 0;
            margin-top: 80px;
        }
    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg fixed-top">
    <div class="container">
        <a class="navbar-brand" href="/">LearnSphere</a>

        <div class="ms-auto d-flex align-items-center gap-3">
            <a href="/" class="nav-link-custom">Home</a>
                         <a href="/my-courses" class="nav-link-custom">My Courses</a>
                      <c:if test="${not empty sessionScope.loggedUser}">
                          <div class="dropdown">
                              <span class="dropdown-toggle fw-semibold"
                                    data-bs-toggle="dropdown"
                                    role="button">
                                  ${sessionScope.loggedUser.name}
                              </span>
                              <ul class="dropdown-menu dropdown-menu-end shadow">
                                  <li><a class="dropdown-item" href="/profile">Profile</a></li>
                                  <li><hr class="dropdown-divider"></li>
                                  <li><a class="dropdown-item text-danger" href="/logout">Logout</a></li>
                              </ul>
                          </div>
                      </c:if>
        </div>
    </div>
</nav>

<!-- COURSES -->
<section class="container my-5">
    <div class="text-center mb-4">
        <h2 class="fw-bold">Explore Courses</h2>
        <p class="text-muted">Choose a course and start learning today</p>
    </div>

    <div class="row g-4">
        <c:forEach var="course" items="${courses}">
            <div class="col-md-4">
                <div class="course-card">
                    <img src="${course.imageUrl}" class="w-100 course-img" alt="Course Image">

                    <div class="course-body">
                        <div class="d-flex justify-content-between align-items-center">
                            <h5 class="fw-bold">${course.title}</h5>
                            <span class="badge bg-primary">₹ ${course.price}</span>
                        </div>

                        <p class="text-muted small mt-2">${course.description}</p>
                        <p class="small mb-2"><strong>Instructor:</strong> ${course.instructor}</p>

                        <div class="d-flex justify-content-between align-items-center">
                         <a href="/course-details?id=${course.id}" class="btn btn-primary btn-sm">
                             View Details
                         </a>

                            <c:choose>
                                <c:when test="${sessionScope.loggedUser == null}">
                                    <a href="/login" class="btn btn-primary btn-sm">Login to Enroll</a>
                                </c:when>

                                <c:when test="${enrolledIds != null && enrolledIds.contains(course.id)}">
                                    <button class="btn btn-success btn-sm" disabled>Enrolled ✔</button>
                                </c:when>

                                <c:otherwise>
                                    <form action="/payment" method="get">
                                        <input type="hidden" name="courseId" value="${course.id}">
                                        <button type="submit" class="btn btn-primary btn-sm">Buy Now</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </div>

                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</section>

<footer>
    <div class="container text-center">
        <p class="mb-0 text-muted">© 2026 LearnSphere. All rights reserved.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
