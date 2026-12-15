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
<style type="text/css">
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@200;300;400;500;600;700&display=swap');
 *{ margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins',sans-serif; } 
 body{ height: 100vh; display: flex; justify-content: center;
 align-items: center; padding: 10px;
  background:  #0F172B;
   }
  .container{ max-width: 700px; width: 100%; background-color: #fff; padding: 25px 30px; border-radius: 5px; box-shadow: 0 5px 10px rgba(0,0,0,0.15); }
   .container .title{ font-size: 25px; font-weight: 500; position: relative; }
    .container .title::before{ content: ""; position: absolute; left: 0; bottom: 0; height: 3px; width: 30px; border-radius: 5px; background: linear-gradient(135deg, #71b7e6, #9b59b6); } 
    .content form .user-details{ display: flex; flex-wrap: wrap; justify-content: space-between; margin: 20px 0 12px 0; } 
    form .user-details .input-box{ margin-bottom: 15px; width: calc(100% / 2 - 20px); }
     form .input-box span.details{ display: block; font-weight: 500; margin-bottom: 5px; } 
    .user-details .input-box input{ height: 45px; width: 100%; outline: none; font-size: 16px; border-radius: 5px; padding-left: 15px; border: 1px solid #ccc; border-bottom-width: 2px; transition: all 0.3s ease; }
     .user-details .input-box input:focus, .user-details .input-box input:valid{ border-color: #9b59b6; }
      form .gender-details .gender-title{ font-size: 20px; font-weight: 500; }
      form .category{ display: flex; width: 80%; margin: 14px 0 ; justify-content: space-between; }
       form .category label{ display: flex; align-items: center; cursor: pointer; }
       form .category label .dot{ height: 18px; width: 18px; border-radius: 50%; margin-right: 10px; background: #d9d9d9; border: 5px solid transparent; transition: all 0.3s ease; }
        #dot-1:checked ~ .category label .one, #dot-2:checked ~ .category label .two, #dot-3:checked ~ .category label .three{ background: #9b59b6; border-color: #d9d9d9; } 
        form input[type="radio"]{ display: none; } form .button{ height: 45px; margin: 35px 0 }
         form .button input{ height: 100%; width: 100%; border-radius: 5px; border: none; color: #fff; font-size: 18px; font-weight: 500; letter-spacing: 1px; cursor: pointer; transition: all 0.3s ease; background: linear-gradient(135deg, #71b7e6, #9b59b6); } 
        form .we input:hover{ /* transform: scale(0.99); */ background: linear-gradient(-135deg, #71b7e6, #9b59b6); }
         @media(max-width: 584px){ .container{ max-width: 100%; } 
         form .user-details .input-box{ margin-bottom: 15px; width: 100%; } 
         form .category{ width: 100%; }
         .content form .user-details{ max-height: 300px; overflow-y: scroll; }
          .user-details::-webkit-scrollbar{ width: 5px; } }
 @media(max-width: 459px){ .container .content .category{ flex-direction: column; } }
 table{
 border:1px solid;
 padding-left:20px;
 padding-right:20px;
 width:107vh;
 }
.bottom{
border:1px solid;


}
form .we input:hover{
 input: transform: scale(0.99);
  margin-botton:center;
}
.container1{
max-width: 700px; width: 100%; background-color: #fff; padding: 25px 30px; border-radius: 5px; 

}

</style>
<body>
<%
List<Menu> menulist=(List<Menu>)session.getAttribute("order");
out.print(menulist.size());
if(menulist==null){
	out.print("Not Found!");
}
int total=0;int amount=0;
int foodPrice=0;int all=0;

String quan1=request.getParameter("quan1");
String quan2=request.getParameter("quan2");
String quan3=request.getParameter("quan3");
String quan4=request.getParameter("quan4");
String quan5=request.getParameter("quan5");
String quan6=request.getParameter("quan6");
String quan7=request.getParameter("quan7");
String quan8=request.getParameter("quan8");


session.setAttribute("q1", quan1);
session.setAttribute("q2", quan2);
session.setAttribute("q3", quan3);
session.setAttribute("q4", quan4);
session.setAttribute("q5", quan5);
session.setAttribute("q6", quan6);
session.setAttribute("q7", quan7);
session.setAttribute("q8", quan8);

%>
     <div class="container">
  <div class="title">Order</div>
  <div class="content"> 
 <form action="successfully.jsp"> 
 <div class="user-details">
 
  <div class="input-box"> 
   <span class="details">Name</span>
   <input type="text" placeholder="Enter your name" required name="name" > 
   </div>
   <div class="input-box"> 
   <span class="details">Phone Number</span>
   <input type="text" placeholder="Enter your phone number" required name="phone" > 
   </div>
   <div class="input-box"> 
     <span class="details">Address</span> 
     <input type="text" placeholder="Enter your address" required name="address" id="address"> 
     </div> 
    <div class="input-box"> 
   <span class="details"></span>
   </div>
     
     <script>
     var ad=document.getElementById("address").value;
     if(!ad.contains("Mandalay")){
    	 ad.innerHtml="No service";
     }
     </script>
     
     <div class="input-box"> 
     <span class="details">Select Food</span>
      <table>
<tr>
<td style="font-weight:bold;">Food Name</td ><td style="font-weight:bold;">Price</td><td style="font-weight:bold;">Quantity</td><td style="font-weight:bold;">amount</td></tr>
<% for(Menu emp:menulist){%>
<tr>
    <td><%=emp.getMname() %></td>
    <td><%=emp.getMprice() %><%out.print("Ks"); %></td>
   
 <%

	 
	 if(emp.getMname().equalsIgnoreCase("Pancakes")){
		 String quan=quan1;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=10000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 
	 if(emp.getMname().equalsIgnoreCase("Steak with rice")){
		 String quan=quan2;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=25000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 
	 if(emp.getMname().equalsIgnoreCase("Egg with toast")){
		 String quan=quan3;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=10000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Malar Shan Kaw")){
		 String quan=quan4;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=18000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Black tea")){
		 String quan=quan5;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=8000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Americano")){
		 String quan=quan6;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=9000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("ChickenFajitas")){
		 String quan=quan7;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=15000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
	 
	 if(emp.getMname().equalsIgnoreCase("Steak")){
		 String quan=quan8;
		 if(quan.isEmpty()){
			 quan="1";
		 }
		 int price=20000;
		 amount=price*Integer.parseInt(quan); %>
		<td><%=quan %></td> 
		<td><%=amount %><%out.print("Ks"); %></td>
<%	 }
 
 %>
   
    </tr>
    <% 
 
         all+=amount;
     }
    %><tr><td></td></tr><tr><td></td></tr><tr><td></td></tr>
    <tr class="bottom" colspan="2">
    <td>All Total:</td><td><%= all %><%out.print("Ks"); %></td>
    </tr>
    
    </table>
     <div class="container1">
    <div class="input-box">
      <input type="submit" value="Submit" style="margin-left:40vh; padding-left:5px;">
      </div> 
 </div>
     </div>
     
         </form>
         
          </div> 
          </div>
  
 
</body>
</html>