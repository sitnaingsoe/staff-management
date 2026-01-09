package model;

import java.sql.SQLException;
import java.util.List;

public interface AdminDAO {
	
	public List<Admin> ListAdmin() throws SQLException;
	public List<Staff> ListStaff() throws SQLException;
	public List<Department> ListDepartment() throws SQLException;
	public void InsertDepartment(Department dept) throws SQLException;
	public void DeleteDepartmentByid( int did) throws SQLException;
	public void InsertStaff(Staff sta) throws SQLException;
	public void DeleteStaffByid(int sid) throws SQLException;
	public Department SelectDepartment(int id) throws SQLException;
	public void UpdateDepartment(Department dept) throws SQLException;
	public void UpdatePassword(Admin ad) throws SQLException;
  }
