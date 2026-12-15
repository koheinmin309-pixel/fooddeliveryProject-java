<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">
h3{
color:red;
}
.error{
margin-top:5vh;
color:red;
margin-left:5vh;

 }
</style>
</head>
<body>
<%
String name = request.getParameter("name");
String pass = request.getParameter("password");

boolean result = false;
String url = "jdbc:mysql://localhost:3306/delivery";
try {
	Class.forName("com.mysql.cj.jdbc.Driver");
} catch (ClassNotFoundException e3) {
	// TODO Auto-generated catch block
	e3.printStackTrace();
}

Connection con = null;
try {
	con = DriverManager.getConnection(url, "root", "1234");
} catch (SQLException e2) {
	// TODO Auto-generated catch block
	e2.printStackTrace();
}
System.out.println("Connectin is successful!!");

String query = "select * from customer where cname=? and cpassword=?";
PreparedStatement sta = null;
try {
	sta = con.prepareStatement(query);
} catch (SQLException e1) {
	// TODO Auto-generated catch block
	e1.printStackTrace();
}
try {
	sta.setString(1, name);
} catch (SQLException e1) {
	// TODO Auto-generated catch block
	e1.printStackTrace();
}
try {
	sta.setString(2, pass);
} catch (SQLException e1) {
	// TODO Auto-generated catch block
	e1.printStackTrace();
}

ResultSet resultSet = null;
try {
	resultSet = sta.executeQuery();
} catch (SQLException e) {

	e.printStackTrace();
}
try {
	while (resultSet.next()) {
		result = true;
	}
} catch (SQLException e) {
	
	e.printStackTrace();
}

if (result == true)
	response.sendRedirect("index.html");
else {
%>
<jsp:include page="login.html" />
 <div class="error"><h3>Sorry! Your name and password do not match!</h3></div>

<%
}
%>
</body>
</html>