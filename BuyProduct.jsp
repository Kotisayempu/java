<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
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
	<h1>
		<%
			ProductBean abean=(ProductBean)session.getAttribute("productBean");
			String data=(String)request.getAttribute("msg");
			ProductBean pb=(ProductBean)request.getAttribute("pbitem");
			
			
		%>
		<form action="bpj" method="post">
				Product Code<input type="text" name="pcode" value="<%=pb.getP_code() %>"><br>
				Product Name<input type="text" name="pname" value="<%=pb.getP_name() %>"><br>
				Product Company<input type="text" name="pcompany"  value="<%=pb.getP_company() %>"><br>
				Product Price<input type="text" name="pprice" value="<%=pb.getP_price() %>"><br>
				Product Quantity<input type="text" name="pqty" value="<%=pb.getP_qty()%>"><br>
				Required No<input type="text" name="reqno"><br>
				<input type="submit" value="BUY">
			</form>
			</h1>
</body>
</html>