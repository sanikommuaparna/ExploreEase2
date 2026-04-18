package p1;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class UpdateProfileServlet
 */
@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateProfileServlet() {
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
		//doGet(request, response);
		

String fullname = request.getParameter("fullname");
String email = request.getParameter("email");

HttpSession session = request.getSession();
String oldEmail = (String) session.getAttribute("email");

try {
  Connection con = DBConnection.getConnection();

  String query = "UPDATE user SET fullname=?, email=? WHERE email=?";

  PreparedStatement ps = con.prepareStatement(query);
  ps.setString(1, fullname);
  ps.setString(2, email);
  ps.setString(3, oldEmail);

  ps.executeUpdate();

  session.setAttribute("user", fullname);
  session.setAttribute("email", email);

  response.sendRedirect("Dashboard.jsp");

  con.close();

} catch(Exception e){
  e.printStackTrace();
}
	}

}
