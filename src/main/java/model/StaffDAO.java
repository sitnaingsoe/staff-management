package model;

import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.http.Part;

public interface StaffDAO {

	public void InsertStaff(Staff sta) throws SQLException;
	public Staff SelectStaff(int id) throws SQLException;
	public void UpdateStaff(Staff sta) throws SQLException; 
	//public  List<String>SelectAllStaffByName(String sname) throws SQLException; // insert into search box by staff name
	//public List<Staff> SelectStaffByName(String sname)throws SQLException;
	public void SaveImage(String cerName, Part cerPart, int id) throws SQLException;
	
}
