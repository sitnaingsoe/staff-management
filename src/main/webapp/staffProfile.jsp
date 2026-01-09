<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
        <%@ page import="java.util.*"%>
<%@ page import="model.Staff"%>
<%@ page import="model.AdminDAOAsscess"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <title>Document</title>
    <style>
        .lv div{
            margin-bottom: 20px;
            font-size: medium;
        }
        .lv ul{
            list-style: none;
            display: flex;
        }
        .lv li{
            margin-left: 20px;
            padding:5px;
            opacity:0.7;
        }
       .work{
        display: none;
       }
    </style>
</head>
<body>
      <div class="header">
        <div class="uni"><img src="photo/ucs.png" alt="ucs"><marquee><h1>UCSMTLA Staff Information System</h1></marquee> </div>
       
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
                <div class="logoContainer"><img src="photo/logo.png" alt="LoGo" class="bat"> <h1>Staff</h1></div>
            <div class="pt"> 
                <ul id="sd">
                    <a href="staffProfile.jsp" class="loginPage"><li><i class="fa-solid fa-file"></i><p class="login">Profile</p></li></a>
                 <a href="staffLeaveForm.jsp" class="loginPage"><li><i class="fa-solid fa-code-pull-request"></i><p class="login">Leave Request</p></li></a>
                 <a href="Staffstatus.jsp" class="loginPage"><li><i class="fa-solid fa-wrench"></i><p class="login">Status</p></li></a>        
                 <a href="Home.jsp" class="loginPage"><li><i class="fa-solid fa-right-from-bracket"></i><p class="login"> Logout</p></li></a>
                </ul>
            </div>
        </div>
        <div class="childTwo">
          <h1>Profile</h1>         
      
          <div class="lv vsc">
            <ul>
                <li class="personInfo"> <h3>Personal Information</h3></li>
                <li class="workInfo"><h3>Work Information</h3></li>

            </ul>
           <%
           int acc=0;
		List<Staff>stalist=new AdminDAOAsscess().ListStaff();
          			for(Staff ss: stalist){
          				acc=ss.getSid();	
          			}
          			HttpSession se=request.getSession();
          			se.setAttribute("stffId",acc);
          			System.out.println(acc);
				 for (Staff ss : stalist) {					 
					 if(ss.getSid()==acc){
			%>
            <div class="personal">
            <div>Name : <%=ss.getSname() %></div>
            <div>E-mail :<%=ss.getEmail() %></div>
            <div>Date of Birth : <%=ss.getDob() %></div>
            <div>Address :<%=ss.getAddress() %></div>
            <div>Phone : <%=ss.getPhone() %></div>
            <div>status : <%=ss.getStatus() %></div>
            <div>Gender :<%=ss.getGender() %></div>
            <div>Religion : <%=ss.getReligion() %></div>
            </div> 
            <div class="work">
           		<div>Department :<%=ss.getDeptname() %></div>
                <div>Salaries :<%=ss.getSalary() %></div>
                <div>Position : <%=ss.getPosition() %></div>
                <div>Experience :<%=ss.getExperience() %></div>              
                <div>Date of haired : <%=ss.getDatehired() %></div>  
                             
            </div>
                 <div class="education">
    
        <h1>NRC Upload</h1>
    <form action="CertificateController"  method="post" enctype="multipart/form-data">
              
        <label for="nrc">Upload Front of NRC:</label>
        <input type="file" name="mycer" accept="image/*"><br><br>
        
        <input type="submit" name="test" value="Upload NRC">
    </form>
    
    <%
    if(request.getParameter("test")!=null){
    	out.println("NRC uploaded successfully!<br>");
     String image=(String)request.getAttribute("imagename");
       
    
    %>
     <iframe src="http://localhost:8080/upload/<%=image%>" width="800" height="600"></iframe>
    <%} %>
        </div>
            <div>    <span><a href="updateStaff.jsp?sid=<%=ss.getSid() %>"><i class="fa-solid fa-pen-to-square"></i></a>&nbsp;Update</span></div>
            <%} }%>
        </div>  
   
      </div>
    </div>
    <script>
        const personInfoTag = document.getElementsByClassName("personInfo")[0];
        const workInfoTag = document.getElementsByClassName("workInfo")[0];
        const personalTag =document.getElementsByClassName("personal")[0];
        const workTag = document.getElementsByClassName("work") [0];

        workInfoTag.addEventListener("click",()=>{
            personalTag.style.display="none";
            workTag.style.display="block";
        })

        personInfoTag.addEventListener("click",()=>{
            personalTag.style.display="block";
            workTag.style.display="none";
        })

    </script>
     <script>

            const profileControlTag=document.getElementsByClassName("gg")[0];
            const menuItemtag=document.getElementsByClassName("menuItem")[0];
            let controlKey=false;

            profileControlTag.addEventListener("click",()=>{
                if(controlKey){
                    menuItemtag.style.display="none";
                    controlKey=false;
                }else{
                    
                    menuItemtag.style.display="block";
                    controlKey=true;
                }
               
            })
            
        </script>
  </body>
</html>