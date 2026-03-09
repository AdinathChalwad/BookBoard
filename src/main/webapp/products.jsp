<%@page import="com.Helper.Message" %>
<%@page import="java.util.Collections" %>
<%@page import="com.Entity.Product" %>
<%@page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page errorPage="error.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products | BookBoard</title>
<%@ include file="base.jsp" %>

<style>

/* ================= PAGE BACKGROUND ================= */
body{
    background:#f1f3f6;
}

/* ================= PRODUCT CARD (SIZE UNCHANGED) ================= */
.card{
    border-radius:12px;
    transition:all .3s ease;
    border:1px solid #e5e7eb;
    overflow:hidden;
    background:#fff;
}

.card:hover{
    transform:translateY(-6px);
    box-shadow:0 18px 35px rgba(0,0,0,.15);
}

/* ================= IMAGE ================= */
.card-img{
    transition:.3s ease;
}

.card:hover .card-img{
    transform:scale(1.05);
}

/* ================= TITLE ================= */
.product-title{
    font-size:0.9rem;
    font-weight:600;
    color:#1f2937;
    min-height:42px;
}

/* ================= DISCOUNT BADGE ================= */
.discount-box{
    background:#c7253e;
    width:60px;
    border-radius:6px;
    height:25px;
    display:flex;
    align-items:center;
    justify-content:center;
}

.discount-box p{
    color:#fff;
    font-size:0.7rem;
    font-weight:600;
    margin:0;
}

/* ================= DEAL TEXT ================= */
.deal-text{
    font-size:0.8rem;
    font-weight:700;
    color:#dc2626;
}

/* ================= PRICE ================= */
.price{
    font-weight:700;
    font-size:1rem;
    color:#111827;
}

.old-price{
    font-size:0.8rem;
    text-decoration:line-through;
    color:#6b7280;
}

/* ================= DELIVERY ================= */
.delivery{
    font-size:0.8rem;
    font-weight:600;
    color:#059669;
}

/* ================= ADD TO CART BUTTON ================= */
.btn-outline-warning{
    font-weight:600;
    border-radius:6px;
    transition:.25s;
}

.btn-outline-warning:hover{
    background:#f59e0b;
    color:#fff;
    box-shadow:0 6px 18px rgba(245,158,11,.4);
}

/* ================= ALERT ================= */
.alert{
    border-radius:8px;
}

</style>
</head>

<body>
<%@ include file="navbar.jsp" %>

<div class="row col-md-12 mt-5">
<div class="card me-0 shadow-lg rounded" style="margin-left:10px">
<div class="card-body ms-3">

<div class="row">

<%
Message msg = (Message) session.getAttribute("Products");
if (msg != null) {
%>
<div class="alert <%= msg.getType() %> text-center fw-bold">
<%= msg.getContent() %>
</div>
<%
}
session.removeAttribute("Products");

List<Product> productList =(List<Product>)session.getAttribute("ProductList");

if (productList != null && !productList.isEmpty()) {
Collections.shuffle(productList);

for (Product product : productList) {
%>

<!-- ================= PRODUCT CARD ================= -->
<div class="card col-md-2 m-4 shadow">

<a href="/products/productView/<%=product.getPid()%>"
class="text-decoration-none text-dark">

<!-- Image -->
<div class="d-flex justify-content-center">
<img class="m-3 card-img"
src="<%= product.getpImage() %>"
style="width:210px; height:200px; object-fit:contain;">
</div>

<hr style="margin:0">

<!-- Title -->
<p class="m-0 product-title">
<%= product.get10Words(product.getpTitle()) %>
</p>

<!-- Discount -->
<div class="d-flex mt-1">
<div class="discount-box">
<p><%=product.getpDiscount()%> off</p>
</div>

<div>
<p class="m-1 deal-text">Limited Time Deal</p>
</div>
</div>

<!-- Price -->
<div class="d-flex" style="height:25px">
<div>
<p class="price">₹ <%=product.getDiscountedPrize()%>.00</p>
</div>
<div>
<p class="m-1 old-price">₹ <%=product.getpPrize()%>.00</p>
</div>
</div>

</a>

<!-- Buy Section -->
<div class="d-flex">
<div>
<p class="m-1 delivery">FREE Delivery</p>
</div>

<div>
<a href="/cart/add?uid=<%=user.getuId()%>&pid=<%=product.getPid()%>"
class="btn btn-outline-warning btn-sm mb-2 ms-4">
Add to Cart
</a>
</div>
</div>

</div>

<%
}
} else {
%>
<p class="text-center text-danger fw-bold">No products available</p>
<%
}
%>

</div>
</div>
</div>
</div>

</body>
</html>