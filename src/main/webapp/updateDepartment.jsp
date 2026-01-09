<%@ page import="model.AdminDAO,model.Department,model.AdminDAOAsscess" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="modal.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <title>Document</title>
    <style>
    form{
    text-align:center;
    margin-top:80px;
    font-size:1.5rem;
    line-height:1.7;
    }
    form input{
    width:40%;
    height:30px;
    border-radius:10px;
    color:#222;
    }
    #add{
    width:130px;
    background:green;
    border-radius:20px;
    height:40px;
    margin-top:30px;
    }
    </style>
</head>
<body>
   <div class="header">
        <div class="uni"><img src="photo/ucs.png" alt="ucs"><h1>UCSMTLA</h1> </div>
        
        <div class="adProfile">
            <img src="photo/profile.png" alt="" class="adpicture">
            <i class="fa-solid fa-ellipsis-vertical  gg"></i>
        <div class="menuItem">
          <h3><i class="fa-regular fa-user"></i>&nbsp;<span>Profile</span></h3>
          <div><i class="fa-regular fa-image"></i><span>Upload Profile</span></div>
          <div><i class="fa-solid fa-shield-halved"></i><span>Change password</span></div>
          <div><i class="fa-solid fa-book"></i><span>Terms of Policy</span></div>
          <div><i class="fa-solid fa-question"></i>&nbsp;<span>About</span></div>
        </div>
    
        </div>
    </div>
    <div class="parent">
      <div class="childOne">
            <div class="logoContainer"><img src="photo/logo.png" alt="LoGo" class="bat"> <h1>Admin</h1></div>
            <div class="pt">
                <ul id="sd">
                 <a href="dashboard.jsp" class="loginPage"><li><i class="fa-brands fa-unity"></i><p class="login">Dashboard</p></li></a>
                 <a href="department.jsp" class="loginPage"><li><i class="fa-solid fa-building-user"></i><p class="login">Department</p></li></a>
                 <a href="staffList.jsp" class="loginPage"><li><i class="fa-solid fa-table"></i><p class="login">Staff List</p></li></a>        
                 <a href="staffLeaveView.jsp" class="loginPage"><li><i class="fa-solid fa-person"></i><p class="login">Leave List</p></li></a>
                 <a href="Home.jsp" class="loginPage"><li><i class="fa-solid fa-right-from-bracket"></i><p class="login">Logout</p><li></a>
                </ul>     
			</div>

        </div>
    <%
int id=Integer.parseInt(request.getParameter("id"));
session.setAttribute("deptid",id);
Department dep=new AdminDAOAsscess().SelectDepartment(id);

%>
    <div class="childTwo">
	<form action="UpdateDepartmentController" method="post">
	 <label for="dname">Department Name:</label>
        <input type="text" id="dname" name="dname" value="<%= dep.getDeptname() %>" required><br>
        <label for="build">Building:</label>
        <input type="text" id="build" name="build" value="<%= dep.getBuilding() %>" required><br>
         <label for="budget">Budget:</label>
        <input type="text" id="budget" name="budget" value="<%= dep.getBudget() %>" required><br>
        <input type="submit" value="Update" id="add">
	</form>
</div>
  </div>


</body>
</html>