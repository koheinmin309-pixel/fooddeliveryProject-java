<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="model.*"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Date, java.text.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Poppins', sans-serif;
}

.container {
	width: 100%;
	height: 1000vh;
	background: #fff;
	display: flex;
	align-items: center;
	justify-content: center;
}

.popup {
	width: 400px;
	background: #fff;
	-webkit-border-radius: 6px;
	-moz-border-radius: 6px;
	border-radius: 6px;
	position: absolute;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%) scale(0.1);
	border: 1px solid;
	padding: 0px 30px 60px;
	color: #333;
	/* visibility: hidden; */
	visibility: visible;
	top: 50%;
	transform: translate(-50%, -50%) scale(1);
}

.popup img {
	width: 100px;
	margin-top: -50px;
	-webkit-border-radius: 50%;
	-moz-border-radius: 50%;
	border-radius: 50%;
	margin-left: 120px;
}

.popup h2 {
	font-size: 38px;
	font-weight: 500;
	margin: 30px 0 10px;
}

.popup button {
	width: 100%;
	margin-top: 50px;
	padding: 10px 0;
	background-color: #ff6f61;
	color: #fff;
	border: 0;
	outline: none;
	font-size: 18px;
	border-radius: 4px;
	box-shadow: 0 5px 5px rgba(0, 0, 0, 0.2);
}
</style>
</head>

<body>
	<%
	List<Menu> menulist = (List<Menu>)session.getAttribute("order");
	int amount=0;
	int all=0;
	int total = 0;
	String name=request.getParameter("name");
	%>

	<div class="container">
		
		<div class="popup" id="popup">
			<img src="img/tick.png" alt=" ">
			<h2 style="text-align: center;">Thank You!</h2>
			<p>
				<%out.println("Name:"+name);%>
			</p>
			
			<%
			Date today = new java.util.Date();
			SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd hh:mm:a");
			String currentDate = sdf.format(today);
			%>
			Today's Date:
			<%=currentDate%><br>
     
              <%String address=request.getParameter("address");
              int feeds=0;
              if(address.contains("Mandalay")){
            	  feeds=1500;
              
				out.println("Delivery Feeds :"+feeds+"ks");}
              else{
            	  out.println("No Delivery Service!");
              }
				%><br>
<%String q1=(String)session.getAttribute("q1");

 for(Menu emp:menulist){
	 if(emp.getMname().equalsIgnoreCase("Pancakes")){
		 String quan=q1;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=10000;
		 amount=price*Integer.parseInt(quan); %>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Steak with rice")){
		 String quan=(String)session.getAttribute("q2");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=25000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 
	 if(emp.getMname().equalsIgnoreCase("Egg with toast")){
		 String quan=(String)session.getAttribute("q3");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=10000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Malar Shan Kaw")){
		 String quan=(String)session.getAttribute("q4");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=18000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Black tea")){
		 String quan=(String)session.getAttribute("q5");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=8000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Americano")){
		 String quan=(String)session.getAttribute("q6");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=9000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("ChickenFajitas")){
		 String quan=(String)session.getAttribute("q7");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=15000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Steak")){
		 String quan=(String)session.getAttribute("q8");
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=20000;
		 amount=price*Integer.parseInt(quan); %>
		
<%	 }
	   
	 all+=amount;
	

 }
    
     out.println("Food Price:"+all+"ks");%><br>
   <% if(address.contains("Mandalay")){
   out.println("All total:"+(all+feeds)+"ks");}
   else{
	   out.println("");
   }
 
 %>
 </tr>
 </table>

			<a href="menu.jsp"><button>OK</button></a>
		</div>

		<%

		%>
	
</body>
</html>