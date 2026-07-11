<!DOCTYPE html>
<html>
<head>
    <title>Add Course</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h3>Add New Course</h3>
    <form action="/instructor/save-course" method="post">

        <input type="text" name="title" class="form-control mb-2" placeholder="Course Title" required>

        <textarea name="description" class="form-control mb-2" placeholder="Description" required></textarea>

        <input type="number" name="price" class="form-control mb-2" placeholder="Price" required>

        <button class="btn btn-primary">Save Course</button>
    </form>
</div>

</body>
</html>
