<%@page import="java.util.Iterator"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@page import="com.pack1.ProductBean"%>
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
			AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
			ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("ProductList");
			out.println("<u>Hello "+abean.getA_fname()+" There are your Product details</u><br><br>");
			
			if(al.size()==0)
				out.println("Product Inventory is Empty : ");
			else
			{
			%>
		<table>
            <tr>
                <th>Product Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Edit</th>
                <th>Delete</th>
            </tr>
            <%
            Iterator<ProductBean> i=al.iterator();
			while(i.hasNext())
			{
				ProductBean pb=i.next();
			
            %>
            <tr>
                <td><%= pb.getP_code() %></td>
                <td><%= pb.getP_name() %></td>
                <td><%= pb.getP_company() %></td>
                <td><%= pb.getP_price() %></td>
                <td><%= pb.getP_qty() %></td>
                <td><a href="edit?pcode=<%= pb.getP_code() %>">Edit</a></td>
                <td><a href="delete?pcode=<%= pb.getP_code() %>">Delete</a></td>
            </tr>
		<%
				}
				%>
				</table><br><br>
				<%
			}
		%>
		<a href="logout">Logout</a>
	</h1>

</body>
</html>