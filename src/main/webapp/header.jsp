<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
     <%@ page import="java.util.*"%>
<%@ page import="model.Department"%>
<%@ page import="model.AdminDAOAsscess"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="modal.css">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <title>Document</title>
    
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