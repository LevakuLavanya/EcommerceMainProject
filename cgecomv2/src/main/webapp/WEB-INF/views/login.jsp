<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | Codegnan Ecom</title>

    <!-- Bootstrap CDN -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Internal CSS -->
    <style>
        body {
            height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1498050108023-c5249f4df085");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 450px;
        }

        .login-container h1 {
            text-align: center;
            color: #007bff;
            font-weight: bold;
        }

        .login-container p {
            text-align: center;
            color: #555;
        }

        .btn-primary {
            background-color: #007bff;
            border: none;
        }

        .btn-primary:hover {
            background-color: #0056b3;
        }

        .create-account {
            text-align: center;
            margin-top: 15px;
        }
    </style>
</head>

<body>

<div class="login-container">
    <h1>Ecommerce</h1>
    <p>Please login to continue</p>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger text-center">
            ${error}
        </div>
    </c:if>

    <!-- Login Form -->
    <form action="/login" method="post">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username" class="form-control" placeholder="Enter username" required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>

        <button type="submit" class="btn btn-primary btn-block">Login</button>
    </form>

    <!-- Create Account -->
    <div class="create-account">
        <a href="/users/create">Create an account</a>
    </div>
</div>

</body>
</html>
