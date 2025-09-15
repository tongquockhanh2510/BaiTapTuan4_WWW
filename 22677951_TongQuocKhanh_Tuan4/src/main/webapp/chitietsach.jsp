<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Chi tiết sách</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <h3>Product details: ${product.name} - Tác giả: ${product.author}</h3>
    <div class="row">
        <div class="col-md-4">
            <img src="${product.image}" alt="${product.name}" class="img-fluid">
        </div>
        <div class="col-md-8">
            <p>Price (VND): ${product.price}</p>
            <p>Quantity: ${product.quantity}</p>
            <p>${product.description}</p>
            <form action="${pageContext.request.contextPath}/cart" method="post">
                <input type="hidden" name="action" value="add"/>
                <input type="hidden" name="id" value="${product.id}"/>
                <div class="form-group">
                    <label>Số lượng:</label>
                    <input type="number" name="qty" value="1" min="1" class="form-control" style="width:120px"/>
                </div>
                <button class="btn btn-success">Add to cart</button>
            </form>
            <a href="${pageContext.request.contextPath}/products">Back to Product List</a>
        </div>
    </div>
</div>
</body>
</html>
