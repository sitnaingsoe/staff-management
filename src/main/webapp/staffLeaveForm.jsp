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
<body>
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
                    <a href="staffProfile.jsp" class="loginPage"><li><i class="fa-solid fa-file"></i><p class="login">Profile</p></li></a>
                 <a href="staffLeaveForm.jsp" class="loginPage"><li><i class="fa-solid fa-code-pull-request"></i><p class="login">Leave Request</p></li></a>
                 <a href="Staffstatus.jsp" class="loginPage"><li><i class="fa-solid fa-wrench"></i><p class="login">Status</p></li></a>        
                 <a href="Home.jsp" class="loginPage"><li><i class="fa-solid fa-right-from-bracket"></i><p class="login"> Logout</p></li></a>
                </ul>
            </div>
        </div>
        <div class="childTwo">
            <h1>Leave Management</h1>
            
            <div class="lv vsc">
                <h3>Apply Leave</h3>
                <fieldset class="fone">
                    <legend>Personal Information</legend>
                    <div class=" pf">
                        <div class="pfChild lf">
                            <form>
                                <label>Reason</label>
                                <input type="text" name="" required>
                                
                                <label>Leave To</label>
                                <input type="email">
                                
                                
                            </form>
                        </div>
                        <div class="pfChild lf">
                            <form>
                                <label>Leave from</label>
                                <input type="date" name="" required>
                                
                                <label>Description </label>
                                <input type="text">
                                
                                
                            </form>
                        </div>                     
                    </div>
                    <input type="submit" value="Submit" class="ls">
                </fieldset>
                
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