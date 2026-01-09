package model;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.http.Part;

public class StaffDAOAsscess implements StaffDAO{

	private Connection con;
	public StaffDAOAsscess(){
		
		try {
			con=new DBConnection().connection();
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
}
	//For staff registration
	@Override
	public void InsertStaff(Staff sta) throws SQLException {
		// TODO Auto-generated method stub
		//sname,email,dob,address,phone,gender,status,religion,deptname,position,salary,datehired,experience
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
	//For Staff select to update
	@Override
	public Staff SelectStaff(int id) throws SQLException {
		// TODO Auto-generated method stub
		//sname,email,dob,address,phone,gender,status,religion,deptname,position,salary,datehired,experience
		Staff sta=new Staff();
		String sql="select * from staff where sid=?";
		PreparedStatement st=con.prepareStatement(sql);
		st.setInt(1, id);
		ResultSet rs=st.executeQuery();
		while(rs.next()) {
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
		}
		
		return sta;
	}
	//for staff update
	@Override
	public void UpdateStaff(Staff sta) throws SQLException {
		// TODO Auto-generated method stub
		PreparedStatement st;	
		String sql="update staff set sname=?,email=?,dob=?, address=?, phone=?, gender=?, status=?, religion=?, deptname=?, position=?, salary=?, datehired=?, experience=? where sid=?";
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
		st.setInt(14, sta.getSid());
		st.executeUpdate();
	}
	@Override
	public void SaveImage(String cerName, Part cerPart, int id) throws SQLException {
		// TODO Auto-generated method stub
		
		
		PreparedStatement st=null;
		String query = "INSERT INTO certificate (cname,cdata,sid) VALUES (?, ?,?)";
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

	}
	

	
	
	
	

