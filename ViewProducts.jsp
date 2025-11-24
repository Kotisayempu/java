<%@ page import="java.util.Iterator" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="com.pack1.ProductBean" %>
<%@ page import="com.pack1.CustomerBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Product Details</title>
</head>
<body>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #74ABE2, #5563DE);
        color: white;
        text-align: center;
        padding-top: 50px;
    }
    h1 {
        margin-bottom: 30px;
    }
    table {
        border-collapse: collapse;
        margin: auto;
        background-color: white;
        color: black;
        border-radius: 10px;
        overflow: hidden;
    }
    th, td {
        padding: 10px 15px;
        border: 1px solid #ccc;
    }
    th {
        background-color: #5563DE;
        color: white;
    }
    a {
        color: red;
        text-decoration: none;
    }
    a:hover {
        text-decoration: underline;
    }
</style>
<%
    CustomerBean cbean = (CustomerBean) session.getAttribute("CustomerBean");
    ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");

    if (cbean == null) {
        response.sendRedirect("customerLogin.jsp");
        return;
    }

    out.println("<h1>Hello " + cbean.getC_fname() + ", here are your product details:</h1>");

    if (al == null || al.isEmpty()) {
        out.println("<p><b>Product inventory is empty :(</b></p>");
    } else {
%>
        <table>
        <h2><bold>
            <tr>
                <th>Product Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Action</th>
            </bold></h2></tr>
<%
        Iterator<ProductBean> i = al.iterator();
        while (i.hasNext()) {
            ProductBean pb = i.next();
%>
            <tr>
                <td><%= pb.getP_code() %></td>
                <td><%= pb.getP_name() %></td>
                <td><%= pb.getP_company() %></td>
                <td><%= pb.getP_price() %></td>
                <td><%= pb.getP_qty() %></td>
                <td><a href="buy?pcode=<%= pb.getP_code() %>">Buy</a></td>
            </tr>
<%
        }
%>
        </table>
<%
    }
%>
    <br><br>
    <a href="logout">Logout</a>
</body>
</html>
