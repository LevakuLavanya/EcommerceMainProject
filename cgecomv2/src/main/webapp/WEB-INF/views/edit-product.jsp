<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%> 
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Product | E-Commerce</title>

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

        .edit-container {
            max-width: 500px;   /* reduced size */
            margin: 50px auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        h1 {
            font-size: 22px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 600;
        }

        label {
            font-size: 14px;
            font-weight: 600;
        }

        .form-control {
            font-size: 14px;
        }

        .current-image img {
            width: 120px;
            border: 1px solid #ddd;
            padding: 5px;
            border-radius: 4px;
        }

        .btn {
            font-size: 14px;
        }

        .cancel-link {
            text-align: center;
            margin-top: 10px;
        }
    </style>
</head>

<body>

<div class="edit-container">
    <h1>Edit Product</h1>

    <form action="/products/edit/${product.id}" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${product.id}">

        <div class="form-group">
            <label>Product Name</label>
            <input type="text" name="name" class="form-control"
                   value="${product.name}" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description" class="form-control"
                      rows="3" required>${product.description}</textarea>
        </div>

        <div class="form-group">
            <label>Price</label>
            <input type="number" name="price" class="form-control"
                   value="${product.price}" step="0.01" required>
        </div>

        <div class="form-group">
            <label>Upload New Image</label>
            <input type="file" name="imageFile" class="form-control">
            <small class="form-text text-muted">
                Leave empty if you do not want to change the image
            </small>
        </div>

        <div class="form-group current-image">
            <label>Current Image</label><br>
            <img src="${product.imagePath}" alt="${product.name}">
        </div>

        <button type="submit" class="btn btn-primary btn-block">
            Update Product
        </button>
    </form>

    <div class="cancel-link">
        <a href="/products" class="btn btn-link">Cancel</a>
    </div>
</div>

</body>
</html>
