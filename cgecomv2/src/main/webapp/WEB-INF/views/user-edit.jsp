<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit User | E-Commerce Admin</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1520607162513-77705c0f0d4a");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
        }

        .edit-user-box {
            max-width: 520px;
            margin: 60px auto;
            background: #ffffff;
            padding: 25px 30px;
            border-radius: 8px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
        }

        h1 {
            text-align: center;
            font-size: 22px;
            margin-bottom: 25px;
            font-weight: 600;
        }

        label {
            font-size: 14px;
            font-weight: 600;
        }

        .form-control {
            font-size: 14px;
        }

        .btn-primary {
            font-size: 14px;
            font-weight: 600;
        }

        .back-link {
            text-align: center;
            margin-top: 12px;
        }
    </style>
</head>

<body>

<div class="edit-user-box">
    <h1>Edit User</h1>

    <form action="/users/update/${user.id}" method="post">

        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username"
                   class="form-control"
                   value="${user.username}" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password"
                   class="form-control"
                   value="${user.password}" required>
        </div>

        <div class="form-group">
            <label>Role</label>
            <select name="role" class="form-control" required>
                <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>User</option>
                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>Admin</option>
            </select>
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="text" name="phone_number"
                   class="form-control"
                   value="${user.phone_number}" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email"
                   class="form-control"
                   value="${user.email}" required>
        </div>

        <button type="submit" class="btn btn-primary btn-block">
            Update User
        </button>
    </form>

    <div class="back-link">
        <a href="/users" class="btn btn-link">Back to User List</a>
    </div>
</div>

</body>
</html>
