<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Checkout</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container">
    <h3>Checkout - Already registered? ...</h3>
    <form action="${pageContext.request.contextPath}/checkout" method="post" class="w-50">
        <div class="form-group">
            <label>Fullname:</label>
            <input type="text" name="fullname" class="form-control" required/>
        </div>
        <div class="form-group">
            <label>Shipping address:</label>
            <input type="text" name="address" class="form-control" required/>
        </div>
        <div class="form-group">
            <label>Total price:</label>
            <input type="text" class="form-control" value="${sessionScope.cart.totalPrice}" readonly/>
        </div>
        <div class="form-group">
            <label>Payment method:</label><br/>
            <input type="radio" name="pm" value="paypal"/> Paypal
            <input type="radio" name="pm" value="atm"/> ATM Debit
            <input type="radio" name="pm" value="card"/> Visa/Master
        </div>
        <button type="submit" class="btn btn-primary">Save</button>
        <a class="btn btn-secondary" href="${pageContext.request.contextPath}/products">Cancel</a>
    </form>
</div>
</body>
</html>
