<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>IUH Bookstore - Danh sách</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <header class="my-3">
        <h1>IUH BOOKSTORE</h1>
        <nav>
            <a href="${pageContext.request.contextPath}/products">Home</a> |
            <a href="${pageContext.request.contextPath}/giohang.jsp">Shopping cart</a>
        </nav>
    </header>

    <div class="row">
        <div class="col-md-3">
            <!-- sidebar -->
            <div class="p-3 border">
                <h5>About Us</h5>
                <p>Some info...</p>
            </div>
        </div>

        <div class="col-md-9">
            <div class="row">
                <c:forEach var="p" items="${products}">
                    <div class="col-md-4 mb-4">
                        <div class="card">
                            <img class="card-img-top" src="${p.image}" alt="${p.name}">
                            <div class="card-body">
                                <h5 class="card-title">${p.name}</h5>
                                <p>Price: ${p.price}</p>
                                <p>Quantity: ${p.quantity}</p>
                                <a href="${pageContext.request.contextPath}/product?id=${p.id}" class="btn btn-sm btn-outline-primary">Product details</a>
                                <form action="${pageContext.request.contextPath}/cart" method="post" style="display:inline-block;">
                                    <input type="hidden" name="action" value="add"/>
                                    <input type="hidden" name="id" value="${p.id}"/>
                                    <input type="hidden" name="qty" value="1"/>
                                    <button class="btn btn-sm btn-success">Add to cart</button>
                                </form>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>
</body>
</html>
