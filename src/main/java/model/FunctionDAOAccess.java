package model;

import java.io.IOException;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Base64;

import jakarta.servlet.http.Part;

public class FunctionDAOAccess implements FunctionDAO{
	private Connection con;
	public FunctionDAOAccess() throws ClassNotFoundException, SQLException{
		
		con=new DBConnection().connection();
	
	}

	@Override
	public void SaveCertificate(String cerName, Part cerPart, int id) throws SQLException {
		// TODO Auto-generated method stub
		PreparedStatement st=null;
		String query = "INSERT INTO certificate (cname, cdata,sid) VALUES (?, ?,?)";
		st=con.prepareStatement(query);
		InputStream inputStream = null;
		try {
			inputStream = cerPart.getInputStream();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st.setString(1, cerName);
        st.setBlob(2, inputStream);
        st.setInt(3, id);
        st.executeUpdate();
		
	}
	
		

	
	@Override
	public byte[] DownloadCertificate(int id) throws SQLException {
		// TODO Auto-generated method stub
		
		   byte[] pdfData = null;
		 String query = "SELECT cname, cdata FROM certificate WHERE sid = ?";
		  PreparedStatement preparedStatement = con.prepareStatement(query);
	         preparedStatement.setInt(1,id);
	         ResultSet resultSet = preparedStatement.executeQuery();
	         if (resultSet.next()) {
	             String filename = resultSet.getString("cname");
	          
	             pdfData = resultSet.getBytes("cdata");
		}
				
		 return pdfData;
		
	}

	@Override
	public void SaveImage(String cerName, Part cerPart, int id) throws SQLException {
		// TODO Auto-generated method stub
		System.out.println("Test Access DAO");
		PreparedStatement st=null;
		String query = "INSERT INTO certificate (cname, cdata,sid) VALUES (?, ?,?)";
		st=con.prepareStatement(query);
		InputStream inputStream = null;
		try {
			inputStream = cerPart.getInputStream();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		st.setString(1, cerName);
        st.setBlob(2, inputStream);
        st.setInt(3, id);
        st.executeUpdate();
		
	}

	@Override
	public byte[] DownloadImage(int id) throws SQLException {
		// TODO Auto-generated method stub

		   byte[] imgData = null;
		 String query = "SELECT imgname, imgdata FROM images WHERE eid = ?";
		  PreparedStatement preparedStatement = con.prepareStatement(query);
	         preparedStatement.setInt(1,id);
	         ResultSet resultSet = preparedStatement.executeQuery();
	         if (resultSet.next()) {
	             String filename = resultSet.getString("imgname");
	          
	             imgData = resultSet.getBytes("imgdata");
		}
				
		 return imgData;
	}
	}
