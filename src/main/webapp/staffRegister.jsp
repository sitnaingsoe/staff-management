<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <title>Document</title>
</head>
<body><div class="container">
  <div class="header">
        <div class="uni"><img src="photo/ucs.png" alt="ucs"><h1>UCSMTLA</h1> </div>
        <div class="formContainer"><form action="" class="searchBar">
            <input type="text" placeholder="Search"> 
            <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
        </form></div>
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
                    <a href="staffRegister.jsp" class="loginPage"><li><i class="fa-solid fa-file"></i><p class="login">Profile</p></li></a>
                 <a href="staffLeaveForm.jsp" class="loginPage"><li><i class="fa-solid fa-code-pull-request"></i><p class="login">Leave Request</p></li></a>
                 <a href="staffRegister.jsp" class="loginPage"><li><i class="fa-solid fa-wrench"></i><p class="login">Status</p></li></a>        
                 <a href="Home.jsp" class="loginPage"><li><i class="fa-solid fa-right-from-bracket"></i><p class="login"> Logout</p></li></a>
                </ul>
            </div>
        </div>
        <div class="childTwo">
            <div class="rs">
                <form action="StaffRegisterController" method="post">
                <fieldset class="fone">
                    <legend>Personal Information</legend>
                    <div class="pf">
                        <div class="pfChild">
                                <label>Name:</label>
                                <input type="text" name="fname" required>
                                <label>E-mail</label>
                                <input type="email" name="femail">
                                <label for="">Date of Birth</label>
                                <input type="date" name="dob">           
                        </div>
                        <div class="pfChild">       
                        	 <label for="">Address</label>
                                <textarea name="address" id="" cols="30" rows="3"></textarea>                  
                                <label for="">Phone no:</label>
                                <input type="tel" name="phone" required> 
                                <label>Gender</label>&nbsp;
                                <input type="radio" name="gender" value="male" style="display: inline;"> Male &nbsp;
                                <input type="radio" name="gender" value="female" style="display: inline;"> Female                                
                        </div>
                        <div class="pfChild">
                         <label for="">Status</label>
                                <select name="status" id="">
                                	<option value=""></option>
                                    <option value="single" name="status">Single</option>
                                    <option value="marrided" name="status">Married</option>
                                </select>
                                <label>Religion</label>
                                <input type="text" name="religion"> 
                    </div>
                    </div>
                </fieldset>
                <fieldset class="ftwo"><legend>Work Information</legend>
                    <div class="pf">
                    <div class="pfChild">                                         
                           <label>Department</label>
                        <input type="text" name="depa" required> 
                        <label for="">Position :</label>
                        <input type="text" name="position">                      
                            <label for="">Salaries</label>
                                <input type="number" name="salary">                                  
                    </div>
                    <div class="pfChild">    
                        <label for="">Experience :</label>
                        <input type="number" name="experience">
                        <label for="">Date Hired</label>
                        <input type="date" name="datehire">
                    </div>
                    </div>
                </fieldset>
                <button type="submit" class="btn" style="background:blue;border-radius:0px;color:#fff;">Save</button>
                </form>
            </div>
        </div>
    </div>
    </div>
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