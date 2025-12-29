<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | E-Commerce</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1556761175-4b46a572b786");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
        }

        h1 {
            color: #ffffff;
            font-weight: bold;
            text-shadow: 2px 2px 6px rgba(0,0,0,0.6);
        }

        .dashboard-card {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-6px);
        }

        .dashboard-card .card-title {
            font-weight: 600;
            font-size: 18px;
        }

        .dashboard-card .card-text {
            font-size: 14px;
            color: #555;
        }

        .dashboard-card .btn {
            margin-top: 12px;
        }
    </style>
</head>

<body>

<div class="container py-4">

    <!-- Header -->
    <jsp:include page="header.jsp" />

    <h1 class="text-center my-4">Admin Dashboard</h1>

    <div class="row">
        <div class="col-md-6 mb-4">
            <div class="card dashboard-card text-center">
                <div class="card-body">
                    <h5 class="card-title">Manage Users</h5>
                    <p class="card-text">
                        Add, edit, or delete users in the system.
                    </p>
                    <a href="/users" class="btn btn-primary">
                        Manage Users
                    </a>
                </div>
            </div>
        </div>

        <div class="col-md-6 mb-4">
            <div class="card dashboard-card text-center">
                <div class="card-body">
                    <h5 class="card-title">Manage Products</h5>
                    <p class="card-text">
                        Add, edit, or delete products in the store.
                    </p>
                    <a href="/products" class="btn btn-primary">
                        Manage Products
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <jsp:include page="footer.jsp" />

</div>

</body>
</html>
