<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.*"%>
<%@ page import="model.AdminDAO,model.Staff"%>
<%@ page import="model.AdminDAOAsscess,model.StaffDAOAsscess"%>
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
    padding:50px;
    background:#fff;
    text-align:center;
    margin:40px 80px;
    font-size:1.5rem;
    line-height:1.8;
    }
    form input{
    width:40%;
    height:30px;
    padding-left:5px;
    border-radius:10px;
    color:#222;
    }
    form textarea{
    margin-left:300px;
    }
    .add{
    width:130px;
    background:blue;
    border-radius:20px;
    height:40px;
    color:#fff;
    margin-top:20px;
    }
    </style>
</head>
<body>
<div class="header">
    <div class="uni"><img src="photo/ucs.png" alt="ucs"><h1>UCSMTLA</h1> </div>
  
       <div class="adProfile">
        <img src="photo/profile.png" alt="" class="adpicture">
        <i class="fa-solid fa-ellipsis-vertical  gg"></i>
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

   
    <div class="childTwo">
	 <form action="MailSentController" method="post" >
        <label for="staffmail">To:</label>
        <input type="email"  name="staffmail" required><br>
        <label for="subject">Subject:</label>
        <input type="text" name="subject" required><br>
        <label for="message">Message:</label>
        <textarea type="text"  name="message" cols="60" rows="5" required></textarea><br>
        <button type="submit" class="add">Send</button>
    </form>
</div>
  </div>


</body>
</html>