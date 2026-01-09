package model;

import java.sql.SQLException;


import jakarta.servlet.http.Part;

public interface FunctionDAO {
	public void SaveCertificate(String cerName, Part cerPart, int id)throws SQLException;
	public void SaveImage(String cerName, Part cerPart, int id)throws SQLException;
	public byte[] DownloadCertificate(int id)throws SQLException;
	public byte[] DownloadImage(int id)throws SQLException;

}
