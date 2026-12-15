package eg;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * Servlet implementation class MyQuizDemo
 */
public class MyQuizDemo extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MyQuizDemo() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		doGet(request, response);
		int score = 0;
		// Retrieve the submitted answers
        String q1 = request.getParameter("q1");
        String q2 = request.getParameter("q2");
        String q3 = request.getParameter("q3");
        String q4 = request.getParameter("q4");
        String q5 = request.getParameter("q5");

        // Check the answers and calculate the score
        if (q1 != null && q1.equals("b")) {
            score++;
        }
        if (q2 != null && q2.equals("d")) {
            score++;
        }
        if (q3 != null && q3.equals("d")) {
            score++;
        }
        if (q4 != null && q4.equals("a")) {
            score++;
        }
        if (q5 != null && q5.equals("a")) {
            score++;
        }

        // Display the quiz results
        response.setContentType("text/html");
        PrintWriter out=response.getWriter();
        out.println("<h1>JavaEE Multiple Choice</h1>");
        out.println("<h1>Quiz Results</h1>");
        out.println("<p>Your score: " + score + " out of 5</p>");
        }


	}


