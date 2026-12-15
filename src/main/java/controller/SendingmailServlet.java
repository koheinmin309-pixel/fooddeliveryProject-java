package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Emailutility;

import java.io.IOException;

/**
 * Servlet implementation class SendingmailServlet
 */
public class SendingmailServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
		 private String host;
		 private String port;
		 private String user;
		 private String pass;
		 
		 public void init() {
		  host = "smtp-relay.brevo.com";
		  port = "587";
		  user = "";
		  pass = "SENDINBLUE_SMTP_KEY";
		  
		 }
		 
    public SendingmailServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		 }

	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		request.setCharacterEncoding("UTF-8");
		 //alll mails
		String name = request.getParameter("name");
		  String email = request.getParameter("email");
		  String question = request.getParameter("question");
		  System.out.println(email+" "+question);
		  String resultMessage = "";

		  try {
		   Emailutility.sendEmail(host, port, user, pass, email,name,question);
		   resultMessage = "The e-mail was sent successfully";
		  } catch (Exception ex) {
		   ex.printStackTrace();
		   resultMessage = "There were an error: " + ex.getMessage();
		  } finally {
		   request.setAttribute("Message", resultMessage);
		   getServletContext().getRequestDispatcher("/contact.jsp").forward(
		     request, response);
		  }
		 }
	}


