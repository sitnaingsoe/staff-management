package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.AdminDAOAsscess;
import model.Department;
import model.Staff;
import model.StaffDAOAsscess;

import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet implementation class UpdateStaffController
 */
public class UpdateStaffController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateStaffController() {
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
		HttpSession session=request.getSession();
		int id=(int)session.getAttribute("staffid");
		Staff sta = new Staff();
		sta.setSid(id);
		sta.setSname(request.getParameter("fname"));
		sta.setEmail(request.getParameter("femail"));
		sta.setDob(request.getParameter("dob"));
		sta.setAddress(request.getParameter("address"));
		sta.setPhone(request.getParameter("phone"));
		sta.setGender(request.getParameter("gender"));
		sta.setStatus(request.getParameter("status"));
		sta.setReligion(request.getParameter("religion"));
		sta.setDeptname(request.getParameter("depa"));
		sta.setPosition( request.getParameter("position"));
		sta.setSalary(request.getParameter("salary"));
		sta.setExperience(request.getParameter("experience"));
		sta.setDatehired(request.getParameter("datehire"));
		
		try {
			new StaffDAOAsscess().UpdateStaff(sta);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		response.sendRedirect("staffProfile.jsp");
	
	}

}
