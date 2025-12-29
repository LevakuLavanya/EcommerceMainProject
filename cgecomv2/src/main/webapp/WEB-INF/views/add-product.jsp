<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Product</title>

    <!-- Bootstrap -->
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- Internal CSS -->
    <style>
       body {
            min-height: 100vh;
            background-image: url("https://images.unsplash.com/photo-1556761175-4b46a572b786");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: Arial, sans-serif;
        }

        .form-container {
            max-width: 450px;
            margin: 60px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
        }

        h1 {
            text-align: center;
            margin-bottom: 25px;
            font-size: 26px;
            color: #333;
        }

        label {
            font-weight: 600;
        }

        .btn-primary {
            width: 100%;
            font-weight: bold;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 15px;
        }
    </style>
</head>

<body>

    <div class="form-container">
        <h1>Add New Product</h1>

        <form action="/products/add" method="post" enctype="multipart/form-data">
            
            <div class="form-group">
                <label for="name">Product Name</label>
                <input type="text" id="name" name="name" class="form-control" required>
            </div>

            <div class="form-group">
                <label for="description">Description</label>
                <textarea id="description" name="description" class="form-control" rows="3" required></textarea>
            </div>

            <div class="form-group">
                <label for="price">Price (Rs.)</label>
                <input type="number" id="price" name="price" class="form-control" step="0.01" required>
            </div>

            <div class="form-group">
                <label for="imageFile">Product Image</label>
                <input type="file" name="imageFile" id="imageFile" class="form-control-file">
            </div>

            <button type="submit" class="btn btn-primary">Add Product</button>
        </form>

        <a href="/products" class="btn btn-secondary back-btn">Back to Product List</a>
    </div>

</body>
</html>
