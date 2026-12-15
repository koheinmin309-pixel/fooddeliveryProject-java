<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="model.*" %>
      <%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
List<Menu> menulist=new MenuDAOAccess().showAllMenu();
out.print("menu"+menulist.size());
%>

<table border="1">
<tr><th>Menu Name</th><th>Menu Price</th></tr>
<% for(Menu emp:menulist){%>
<tr>
    <td><%=emp.getMname() %></td>
    <td><%=emp.getMprice() %></td></tr>
    <%} %>
   
</body>
</html>