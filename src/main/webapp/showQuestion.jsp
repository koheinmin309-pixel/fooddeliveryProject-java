<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
body{
background-color:#0F172B;
}
.container{
text-align:center;
background-color:white;
max-width: 500px;
	margin-top: 200px;
	margin-left: 350px;
	padding: 20px;
	padding-top:50px;
	border: 1px solid #ccc;
	border-radius: 5px;
	height:30vh;
	
}
 
</style>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<div class="container">
<h1>Successfully!!</h1>
<%
out.println("Your Question: "+request.getParameter("question"));
%><br><br>
<a href="index.html" ><input type="submit" value="Submit" style=" border:white; border-radius:2px; height:30Px;background: linear-gradient(135deg, #71b7e6, #9b59b6);  "></a>
</div>
</body>
</html>