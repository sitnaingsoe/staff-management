package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Admin;
import model.AdminDAO;
import model.AdminDAOAsscess;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;

import javax.mail.Session;

/**
 * Servlet implementation class LoginController
 */
public class LoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
    private AdminDAO  model;

    public LoginController(AdminDAO model) {
        this.model = model;
    }
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginController() {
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
		
		String adname1 = "Admin";String adpassword1=null;
		int adminId=0;
	    String adname = request.getParameter("adname");
	    String adpassword = request.getParameter("adpassword");
		try {
			List<Admin> admlist=new AdminDAOAsscess(). ListAdmin();
			 for (Admin ad : admlist) {
				 adminId=ad.getAdid();
				  adname1= ad.getAdname();
				  adpassword1=ad.getAdpassword();
				 
			 }
			if(adpassword1.equals(adpassword) && adname1.equals(adname) ) {
					RequestDispatcher rd=request.getRequestDispatcher("dashboard.jsp");
					rd.forward(request, response);
				}else {
					 String errorMessage = "Invalid username or password";
					    request.setAttribute("error", errorMessage);
		                request.getRequestDispatcher("Home.jsp").forward(request, response);
			}
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		HttpSession session=request.getSession();
		session.setAttribute("adminName",adname1);
	}
	}

