<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="header.jsp" %>

<!DOCTYPE html>
<html>
<head>
    <title>Product List - Ecommerce</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- INTERNAL CSS (BACKGROUND + ECOMMERCE STYLE) -->
    <style>
        /* Full page ecommerce background */
        body {
            background-image: url("/images/ecommerce-bg.jpg");
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            min-height: 100vh;
        }

        /* White content area */
        .product-container {
            background: rgba(255, 255, 255, 0.95);
            padding: 30px;
            border-radius: 12px;
            margin-top: 30px;
            margin-bottom: 30px;
        }

        /* Product cards */
        .product-card {
            border-radius: 10px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        .card-title {
            font-weight: 600;
        }

        .card-text {
            color: #555;
        }
    </style>
</head>

<body>

<div class="container product-container">

    <h1 class="text-center my-4">Product List</h1>

    <!-- Add Product (Admin Only) -->
    <c:if test="${loggedInUser.role == 'ADMIN'}">
        <a href="/products/add" class="btn btn-success mb-3">
            Add New Product
        </a>
    </c:if>

    <!-- Products Grid -->
    <div class="row">
        <c:forEach var="product" items="${products}">
            <div class="col-md-4 mb-4">
                <div class="card product-card h-100">

                    <!-- Product Image -->
                    <img src="${product.imagePath}"
                         class="card-img-top"
                         alt="${product.name}"
                         style="height:200px; object-fit:cover;">

                    <div class="card-body">
                        <h5 class="card-title">${product.name}</h5>
                        <p class="card-text text-truncate">
                            ${product.description}
                        </p>
                        <p class="text-primary font-weight-bold">
                            ₹ ${product.price}
                        </p>
                    </div>

                    <div class="card-footer bg-transparent border-0">

                        <!-- USER -->
                        <c:if test="${loggedInUser.role != 'ADMIN'}">
                            <form action="/cart/add" method="post" class="d-flex">
                                <input type="hidden" name="productId"
                                       value="${product.id}">
                                <input type="number" name="quantity"
                                       value="1" min="1"
                                       class="form-control form-control-sm mr-2"
                                       style="width:60px;">
                                <button type="submit"
                                        class="btn btn-primary btn-sm">
                                    Add to Cart
                                </button>
                            </form>
                        </c:if>

                        <!-- ADMIN -->
                        <c:if test="${loggedInUser.role == 'ADMIN'}">
                            <a href="/products/edit/${product.id}"
                               class="btn btn-warning btn-sm mt-2">
                                Edit
                            </a>
                            <a href="/products/delete/${product.id}"
                               class="btn btn-danger btn-sm mt-2">
                                Delete
                            </a>
                        </c:if>

                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <!-- View Cart -->
    <c:if test="${loggedInUser.role != 'ADMIN'}">
        <a href="/cart" class="btn btn-secondary float-right mt-3">
            View Cart
        </a>
    </c:if>

</div>

<%@ include file="footer.jsp" %>

</body>
</html>
