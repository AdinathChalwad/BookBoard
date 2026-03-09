<%@page import="com.Entity.OrderDetail"%>
<%@page import="com.Helper.Message"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page errorPage="error.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order's List</title>
<%@include file="base.jsp" %>
</head>

<body>

<%@include file="navbar.jsp" %>

<div class="container" style="margin-top:5em">

<a href="/admin" class="nav-link m-2">
<i class="fa-solid fa-reply"></i> Back
</a>

<%
Message msg = (Message) session.getAttribute("orderStatus");
if(msg != null){
%>

<div class="alert text-center <%=msg.getType()%>">
<%=msg.getContent()%>
</div>

<%
session.removeAttribute("orderStatus");
}
%>

<div class="card shadow">
<div class="card-body">

<h4 class="text-center">List of All Orders</h4>
<hr>

<table class="table table-bordered table-hover text-center align-middle">

<thead class="table-dark">
<tr>
<th>Order Id</th>
<th>Image</th>
<th>Title</th>
<th>Date</th>
<th>Quantity</th>
<th>Price</th>
<th>Status</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
List<OrderDetail> orders =
(List<OrderDetail>) session.getAttribute("OrdersList");

if(orders != null && !orders.isEmpty()){

for(OrderDetail order : orders){
%>

<tr>

<form action="/admin/updateStatus/<%=order.getOid()%>" method="post">

<td>
<b><%=order.getOid()%></b><br>
Email: <%=order.getEmail()%>
</td>

<td>
<img src="<%=order.getImage()%>"
style="height:100px;width:100px;object-fit:cover;">
</td>

<td>
<%=order.getTitle()!=null ? order.getTenWords(order.getTitle()) : "No Title"%>
</td>

<td>
<%=order.getOrderDate()%>
</td>

<td>
<%=order.getQuentity()%>
</td>

<td>
₹ <%=order.getPrice()%>
</td>

<td>

<div class="mb-1">
<span class="badge bg-secondary">
<%=order.getStatus()%>
</span>
</div>

<select name="orderStatus" class="form-select" required>
<option disabled selected>--Select--</option>
<option>In Progress</option>
<option>Out For Delivery</option>
<option>Order Delivered</option>
<option>Order Cancelled</option>
</select>

</td>

<td>
<button type="submit" class="btn btn-success btn-sm">
Update
</button>
</td>

</form>

</tr>

<%
}
}else{
%>

<tr>
<td colspan="8">No Orders Found</td>
</tr>

<%
}
%>

</tbody>

</table>

</div>
</div>
</div>

</body>
</html>