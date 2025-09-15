<%@ page import="iuh.fit.tongquockhanh_tuan4.model.Cart" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>


<%
    Cart cart = (Cart) session.getAttribute("cart");
%>

<html>
<head>
    <title>Your Shopping Cart</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <h3>YOUR SHOPPING CART</h3>
    <c:choose>
        <c:when test="${not empty sessionScope.cart}">
            <table class="table table-bordered">
                <thead>
                <tr><th>Product ID</th><th>Product name</th><th>Price</th><th>Qty</th><th>Total</th><th>Remove</th></tr>
                </thead>
                <tbody>
                <c:forEach var="entry" items="${sessionScope.cart.items}">
                    <c:set var="key" value="${entry.key}"/>
                    <c:set var="ci" value="${entry.value}"/>
                    <tr>
                        <td>${ci.product.id}</td>
                        <td>${ci.product.name}</td>
                        <td>${ci.product.price}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/cart" method="post">
                                <input type="hidden" name="action" value="update"/>
                                <input type="hidden" name="id" value="${ci.product.id}"/>
                                <input type="number" name="qty" value="${ci.quantity}" min="0" style="width:60px"/>
                                <button class="btn btn-sm btn-primary">Update</button>
                            </form>
                        </td>
                        <td>${ci.product.price * ci.quantity}</td>
                        <td>
                            <form action="${pageContext.request.contextPath}/cart" method="post">
                                <input type="hidden" name="action" value="remove"/>
                                <input type="hidden" name="id" value="${ci.product.id}"/>
                                <button class="btn btn-sm btn-danger">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>

            <div class="text-right">
                <strong>Total price (VND):</strong> ${sessionScope.cart.totalPrice}
            </div>
            <a href="${pageContext.request.contextPath}/checkout" class="btn btn-success">Checkout</a>
        </c:when>
        <c:otherwise>
            <p>Your cart is empty. <a href="${pageContext.request.contextPath}/products">Go shopping</a></p>
        </c:otherwise>
    </c:choose>
</div>
</body>
</html>
