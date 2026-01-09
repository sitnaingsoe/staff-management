package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class AdminDAOAsscess implements AdminDAO{

	private Connection con;
	public AdminDAOAsscess() throws ClassNotFoundException, SQLException{
		con=new DBConnection().connection();
	}
	public List<Admin> ListAdmin() throws SQLException {
		// TODO Auto-generated method stub
		List<Admin> admlist=new ArrayList<>();		
		PreparedStatement st;
		ResultSet rs;
		st=con.prepareStatement("select * from admin");
		rs=st.executeQuery();
		while(rs.next()) {
			Admin adm=new Admin();
			adm.setAdname(rs.getString("adname"));
			adm.setAdpassword(rs.getString("adpassword"));
			admlist.add(adm);			
		}
		return admlist;
	}
	//For display all staff list 
		public List<Staff> ListStaff() throws SQLException {
			List<Staff> stalist=new ArrayList<>();			
			PreparedStatement st;
			ResultSet rs;
			st=con.prepareStatement("select * from staff");
			rs=st.executeQuery();
			while(rs.next()) {
				Staff sta=new Staff();
				sta.setSid(rs.getInt("sid"));
				sta.setSname(rs.getString("sname"));
				sta.setEmail(rs.getString("email"));
				sta.setDob(rs.getString("dob"));
				sta.setAddress(rs.getString("address"));
				sta.setPhone(rs.getString("phone"));
				sta.setGender(rs.getString("gender"));
				sta.setStatus(rs.getString("status"));
				sta.setReligion(rs.getString("religion"));
				sta.setDeptname(rs.getString("deptname"));
				sta.setPosition(rs.getString("position"));
				sta.setSalary(rs.getString("salary"));
				sta.setDatehired(rs.getString("datehired"));
				sta.setExperience(rs.getString("experience"));				
				stalist.add(sta);				
			}
			return stalist;
		}
		
		//For display all department list 
		
		public List<Department> ListDepartment() throws SQLException {
			List<Department> deptlist=new ArrayList<>();			
			PreparedStatement st;
			ResultSet rs;
			st=con.prepareStatement("select * from department");
			rs=st.executeQuery();
			while(rs.next()) {
				Department dept=new Department();
				dept.setDeptid(rs.getInt("deptid"));
				dept.setDeptname(rs.getString("deptname"));
				dept.setBuilding(rs.getString("building"));
				dept.setBudget(rs.getString("budget"));								
				deptlist.add(dept);				
			}
			return deptlist;
		}
		//For adding new department to department list 
		public void InsertDepartment(Department dept)  throws SQLException {
			// TODO Auto-generated method stub
			PreparedStatement st;
			String sql="insert into department(deptname,building,budget) values(?,?,?)";
			st=con.prepareStatement(sql);
			st.setString(1,dept.getDeptname());
			st.setString(2,dept.getBuilding());
			st.setString(3,dept.getBudget());									
			st.executeUpdate();
			st.close();
		}
		//For deleting department from department list 
		public void DeleteDepartmentByid(int did) throws SQLException {
			// TODO Auto-generated method stub
			PreparedStatement st=con.prepareStatement("delete from department where deptid=?");
			st.setInt(1, did);
			st.executeUpdate();
			st.close();
		}
		@Override
		public void InsertStaff(Staff sta) throws SQLException {
			// TODO Auto-generated method stub
			PreparedStatement st;
			String sql="insert into staff(sname,email,dob,address,phone,gender,status,religion,deptname,position,salary,datehired,experience) values(?,?,?,?,?,?,?,?,?,?,?,?,?)";
			st=con.prepareStatement(sql);
			st.setString(1,sta.getSname());
			st.setString(2,sta.getEmail());
			st.setString(3,sta.getDob());
			st.setString(4,sta.getAddress());
			st.setString(5,sta.getPhone());
			st.setString(6,sta.getGender());
			st.setString(7,sta.getStatus());
			st.setString(8,sta.getReligion());
			st.setString(9,sta.getDeptname());
			st.setString(10,sta.getPosition());
			st.setString(11,sta.getSalary());
			st.setString(12,sta.getDatehired());
			st.setString(13,sta.getExperience());
			st.executeUpdate();
			st.close();
		}		
		//For deleting staff from staff list 
		public void DeleteStaffByid( int sid) throws SQLException{
			PreparedStatement st=con.prepareStatement("delete from staff where sid=?");
			st.setInt(1, sid);
			st.executeUpdate();
			st.close();
		}
		//For select department to edit
		@Override
		public Department SelectDepartment(int id) throws SQLException {
			// TODO Auto-generated method stub
			Department dep=new Department();
			String sql="select * from department where deptid=?";
			PreparedStatement st=con.prepareStatement(sql);
			st.setInt(1, id);
			ResultSet rs=st.executeQuery();
			while(rs.next()) {
				dep.setDeptname(rs.getString("deptname"));
				dep.setBuilding(rs.getString("building"));
				dep.setBudget(rs.getString("budget"));				
			}
			return dep;
		}
		//For update department
		@Override
		public void UpdateDepartment(Department dept) throws SQLException {
			// TODO Auto-generated method stub
			PreparedStatement st;			
			String sql="update department set deptname=?,building=?,budget=? where deptid=?";
			st=con.prepareStatement(sql);
			st.setString(1,dept.getDeptname());
			st.setString(2,dept.getBuilding());
			st.setString(3, dept.getBudget());
			st.setInt(4,dept.getDeptid());
			st.executeUpdate();
		}
		@Override
		public void UpdatePassword(Admin ad) throws SQLException {
			// TODO Auto-generated method stub
			PreparedStatement st;			
			String sql="update admin set adname=?, adpassword=? where adid=?";
			st=con.prepareStatement(sql);
			st.setString(1,ad.getAdname());
			st.setString(2,ad.getAdpassword());
			st.setInt(3, ad.getAdid());
			st.executeUpdate();
		}
		
		
			
}
			
		
  
