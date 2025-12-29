<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Products | E-Commerce</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1556740738-b6a63e27c4df");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
        }

        .page-container {
            padding: 30px;
        }

        h1, h2 {
            color: #333;
            font-weight: 600;
        }

        .card {
            background: #ffffff;
            border-radius: 6px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            margin-bottom: 25px;
        }

        table th {
            background-color: #f2f2f2;
            font-size: 14px;
            font-weight: 600;
        }

        table td {
            font-size: 14px;
        }

        .btn {
            font-size: 14px;
        }

        .nav-buttons a {
            margin-right: 10px;
        }
    </style>
</head>

<body>

<div class="container page-container">

    <!-- Product List -->
    <div class="card p-4">
        <h1 class="mb-4">Product List</h1>

        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>Product ID</th>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Price</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td>${product.id}</td>
                        <td>${product.name}</td>
                        <td>${product.description}</td>
                        <td>${product.price}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <!-- Add Product -->
    <div class="card p-4">
        <h2 class="mb-3">Add New Product</h2>

        <form action="/products/add" method="post">
            <div class="form-group">
                <label>Product Name</label>
                <input type="text" name="name" class="form-control" required>
            </div>

            <div class="form-group">
                <label>Description</label>
                <textarea name="description" class="form-control" rows="3" required></textarea>
            </div>

            <div class="form-group">
                <label>Price</label>
                <input type="number" name="price" class="form-control" step="0.01" required>
            </div>

            <button type="submit" class="btn btn-primary">
                Add Product
            </button>
        </form>
    </div>

    <!-- Navigation -->
    <div class="nav-buttons text-center">
        <a href="/cart" class="btn btn-secondary">View Cart</a>
        <a href="/logout" class="btn btn-danger">Logout</a>
    </div>

</div>

</body>
</html>
