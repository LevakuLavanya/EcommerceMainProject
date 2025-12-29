<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Account | Codegnan Ecom</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1556740738-b6a63e27c4df");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
        }

        .register-card {
            background: rgba(255, 255, 255, 0.96);
            padding: 25px 28px;
            border-radius: 10px;
            width: 100%;
            max-width: 420px; /* reduced size */
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }

        .register-card h1 {
            text-align: center;
            font-size: 22px;
            margin-bottom: 20px;
            color: #007bff;
            font-weight: bold;
        }

        .form-group label {
            font-size: 14px;
            font-weight: 600;
        }

        .form-control {
            height: 38px;
            font-size: 14px;
        }

        .btn-primary {
            font-size: 15px;
            padding: 8px;
        }

        .back-link {
            text-align: center;
            margin-top: 12px;
        }

        .back-link a {
            font-size: 14px;
            color: #555;
        }
    </style>
</head>

<body>

<div class="register-card">
    <h1>Create Account</h1>

    <form action="/users/create" method="post">

        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" class="form-control" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <div class="form-group">
            <label>Role</label>
            <select name="role" class="form-control" required>
                <option value="USER">User</option>
                <option value="ADMIN">Admin</option>
            </select>
        </div>

        <div class="form-group">
            <label>Phone Number</label>
            <input type="text" name="phone_number" class="form-control" required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary btn-block">
            Create Account
        </button>
    </form>

    <div class="back-link">
        <a href="/users"> Back to User List</a>
    </div>
</div>

</body>
</html>
