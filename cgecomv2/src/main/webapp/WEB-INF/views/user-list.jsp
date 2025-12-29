<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User List | Codegnan Ecom</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1498050108023-c5249f4df085");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
        }

        h1 {
            text-align: center;
            margin: 30px 0;
            color: #ffffff;
            font-weight: bold;
            text-shadow: 1px 1px 5px rgba(0,0,0,0.6);
        }

        .table-container {
            max-width: 1000px;
            margin: auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        }

        table th {
            background-color: #f8f9fa;
            font-weight: 600;
            font-size: 14px;
        }

        table td {
            font-size: 14px;
            vertical-align: middle;
        }

        .btn-primary {
            font-size: 14px;
            padding: 6px 12px;
        }
    </style>
</head>

<body>

<h1>User List</h1>

<div class="table-container">
    <a href="/users/create" class="btn btn-primary mb-3">
        + Create New User
    </a>

    <table class="table table-bordered table-hover">
        <thead>
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Role</th>
                <th>Phone Number</th>
                <th>Email</th>
                <th style="width: 150px;">Actions</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="user" items="${users}">
                <tr>
                    <td>${user.id}</td>
                    <td>${user.username}</td>
                    <td>${user.role}</td>
                    <td>${user.phone_number}</td>
                    <td>${user.email}</td>
                    <td>
                        <a href="/users/edit/${user.id}" class="btn btn-warning btn-sm">Edit</a>
                        <a href="/users/delete/${user.id}"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Are you sure?')">
                           Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
