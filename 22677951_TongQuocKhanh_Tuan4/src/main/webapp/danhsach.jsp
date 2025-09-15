<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>IUH BOOKSTORE - Product List</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background: #fff;
        }
        /* Header + Menu chung 1 nền chuyển màu */
        .header-nav-bg {
            width: 100%;
            background: linear-gradient(to bottom, #b2b2b2 0%, #dfc9af 70%, #f7e5c8 100%);
            border-bottom: 2px solid #e1e1e1;
            padding-bottom: 12px;
        }
        .header-content {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            padding-left: 18px;
            padding-top: 7px;
        }
        .header-title {
            font-size: 2rem;
            font-weight: bold;
            color: #eee;
            font-family: 'Times New Roman', serif;
            text-shadow: 1px 1px 2px #555;
            letter-spacing: 1px;
            margin-top: 2px;
        }
        .nav {
            display: flex;
            gap: 9px;
            margin-top: 8px;
            margin-right: 36px;
        }
        .nav a {
            display: inline-block;
            padding: 6px 18px;
            background: rgba(120,120,120,0.32);
            color: #fff;
            font-weight: bold;
            font-size: 15px;
            border-radius: 3px 3px 0 0;
            text-decoration: none;
            border: 1.5px solid #aaa;
            border-bottom: none;
            margin-bottom: 0;
            box-shadow: 1px 1px 3px #99999935;
            transition: background 0.2s, color 0.2s;
        }
        .nav a.active,
        .nav a:hover {
            background: #fff;
            color: #333;
        }
        /* Các phần còn lại giữ nguyên như ví dụ trước */
        .container {
            display: flex;
            margin-top: 10px;
        }
        .left-column {
            width: 210px;
            margin-left: 12px;
            margin-right: 10px;
        }
        .box {
            border: 1px solid #bbb;
            background: #f6f6f6;
            margin-bottom: 15px;
            padding: 12px;
            font-size: 14px;
        }
        .main-content {
            flex: 1;
        }
        .product-list {
            display: flex;
            flex-wrap: wrap;
            gap: 16px 11px;
        }
        .product {
            border: 1px solid #aaa;
            background: #fff;
            width: 170px;
            min-height: 285px;
            margin-bottom: 10px;
            text-align: center;
            padding: 8px 3px 10px 3px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
        }
        .product-title {
            font-size: 14px;
            font-weight: bold;
            min-height: 38px;
            margin-bottom: 4px;
        }
        .product img {
            width: 95px;
            height: 130px;
            object-fit: cover;
            border: 1px solid #aaa;
            margin-bottom: 5px;
            background: #fafafa;
        }
        .product-info {
            font-size: 13px;
            margin-bottom: 2px;
        }
        .product a {
            font-size: 13px;
            color: #1d4c97;
            text-decoration: underline;
            display: block;
            margin-bottom: 2px;
        }
        .product a:hover {
            color: #b40;
        }
        @media (max-width: 900px) {
            .header-content { flex-direction: column; align-items: flex-start; }
            .nav { margin-right: 0; }
        }
    </style>
</head>
<body>
<div class="header-nav-bg">
    <div class="header-content">
        <span class="header-title">IUH BOOKSTORE</span>
        <div class="nav">
            <a href="#">HOME</a>
            <a href="#">EXAMPLES</a>
            <a href="#">SERVICES</a>
            <a href="#" class="active">PRODUCTS</a>
            <a href="#">CONTACT</a>
        </div>
    </div>
</div>
<div class="container">
    <div class="left-column">
        <div class="box">
            <b>ABOUT US</b>
            <div style="font-size: 13px;">About us information will be here... <a href="#" style="font-size:12px;">Read More &raquo;</a></div>
        </div>
        <div class="box">
            <b>SEARCH SITE</b>
            <form method="get" action="${pageContext.request.contextPath}/products">
                <input style="width: 95%; margin-top: 8px;" type="text" name="q" placeholder="" />
            </form>
        </div>
    </div>
    <div class="main-content">
        <div class="product-list">
            <c:forEach var="product" items="${list}">
                <div class="product">
                    <div class="product-title">${product.name}</div>
                    <img src="${product.image}" alt="${product.name}" />
                    <div class="product-info">Price: ${product.price}</div>
                    <div class="product-info">Quantity: ${product.quantity}</div>
                    <a href="${pageContext.request.contextPath}/productdetail?id=${product.id}">Product details</a>
                    <a href="${pageContext.request.contextPath}/cart?action=add&id=${product.id}">Add to cart</a>
                </div>
            </c:forEach>
        </div>
    </div>
</div>
</body>
</html>