<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<style>
		    body {
        font-family: "Poppins", sans-serif;
        display: flex;
        background-color: #ccc;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
h1 {
        color: #333;
        margin-bottom: 30px;
    }

    input[type] {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border: 1px solid #ccc;
        border-radius: 10px;
        font-size: 16px;
        transition: 0.3s;
    }

    input[type]:focus {
        border-color: #66a6ff;
        outline: none;
        box-shadow: 0 0 5px rgba(102,166,255,0.5);
    }

    input[type="submit"] {
        background: #66a6ff;
        color: white;
        border: none;
        padding: 12px 30px;
        border-radius: 30px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    input[type="submit"]:hover {
        background: #daf706;
        transform: scale(1.05);
    }
	</style>

<body>
	<center>
		<h1><u>
			<%
				AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
				ProductBean pb=(ProductBean)request.getAttribute("pbitem");
				out.println("Hello "+abean.getA_fname()+" Plase edit<br><br>");
			%>
			<form action="update" method="post">
			Product Price<input type="text" name="pprice" value="<%=pb.getP_price() %>"><br><br>
			Product Quantity<input type="text" name="pqty" value="<%=pb.getP_qty() %>"><br><br>
			<input type="hidden" name="pcode"value="<%=pb.getP_code() %>"><br><br>
			<input type="submit" value="Update"><br><br>
			</form>
		</h1>
</body>
</html>