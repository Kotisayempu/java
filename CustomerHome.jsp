<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<center>
		<h1>
			<%
				CustomerBean cbean=(CustomerBean)session.getAttribute("CustomerBean");
				out.println("Welcome Mr."+cbean.getC_fname()+"!!!<br><br>");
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
			<a href="view2">View Product</a>
			<a href="logout">Logout</a>
		</h1>
</body>
</html>