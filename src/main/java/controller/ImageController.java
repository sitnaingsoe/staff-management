package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.FunctionDAOAccess;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.SQLException;

/**
 * Servlet implementation class ImageController
 */
@MultipartConfig(fileSizeThreshold = 1024 * 1024,
maxFileSize = 1024 * 1024 * 5, 
maxRequestSize = 1024 * 1024 * 5 * 5)
public class ImageController extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ImageController() {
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
		response.setContentType("images/*"); 
		String uploadPath="C:/Program Files/Apache Software Foundation/Tomcat 10.0/webapps/upload";

	 //@add asaw
        
        String fileName = "";
        Part filePart = request.getPart("myimage");

        if (filePart != null) {
            fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            File uploadFile = new File(uploadPath, fileName);
            //try-with-resources mean that automatically close resource after block execute
            try (InputStream fileContent = filePart.getInputStream()) {
                Files.copy(fileContent, uploadFile.toPath(), StandardCopyOption.REPLACE_EXISTING);
            }
            
          
        }
        
        //to save file to database
        
		try {
			new FunctionDAOAccess().SaveImage(fileName, filePart, 25);
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	
    //end database
        //@end
        request.setAttribute("imagename", fileName);
        RequestDispatcher rd=request.getRequestDispatcher("/certificateForm.jsp");
        rd.forward(request, response);
	}

}
