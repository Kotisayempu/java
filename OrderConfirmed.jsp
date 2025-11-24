<%@page import="com.pack1.CustomerBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Order Confirmed</title>
</head>
<style>
		 a {
        display: block;
        font-size: 20px;
        text-decoration: none;
        color: #0078d7;
        margin: 5px 0;
        padding: 10px 0;
        border: 2px solid #0078d7;
        border-radius: 10px;
        transition: all 0.3s ease;
    }

    a:hover {
        background-color: #0078d7;
        color: white;
        transform: scale(1.05);
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    }m
    </style>
<body>
<center>
<h1>
<%
    CustomerBean cb = (CustomerBean) session.getAttribute("CustomerBean");
    ProductBean pb = (ProductBean) session.getAttribute("ProductBean");
    int reqQty = (int) session.getAttribute("reqQty");
    int updatedQty = (int) session.getAttribute("updatedQty");
    int totalPrice = (int) session.getAttribute("totalPrice");
%>

	Hello <%= cb.getC_fname() %><br><br>

	Product Name: <%= pb.getP_name() %><br>
	
	Quantity ordered: <%= reqQty %><br><br>

	<b>Total price: <%= totalPrice %></b><br><br>

	Remaining Stock: <%= updatedQty %><br><br>

	<a href="view2">View Product</a>
	<a href="logout">Logout</a>

</h1>

</body>
</html>
