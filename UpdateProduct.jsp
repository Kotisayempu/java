<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
	<center>
	<h1>
	<u>
		<%
			AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
			String data=(String)request.getAttribute("msg");
			out.println("Hello "+abean.getA_fname()+"<br><br>");
			out.println(data+"<br><br>");
		%>	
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
    }
    </style>
		<a href="AddProduct.html">Add Product</a><br>
		<a href="view1">View Product</a><br>
		<a href="logout">Logout</a><br>
	
	</h1>

</body>
</html>