
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <title>Document</title>
    <link rel="stylesheet" href="modal.css">
</head>
<body>
 
    <div class="type">
        <div class="admin" id="btn">
            <img src="photo/admin.png" alt="adm">
        </div>      
         <a href="staffRegister.jsp"><div class="user">
            <img src="photo/user.png" alt="user">
        </div></a>
        
    </div>


    <div id="myModal" class="modal">
        <div class="modal-content">
          <span class="close"><i class="fa-solid fa-xmark"></i></span>
          <div class="pay-form">
            <h2>Login Form For Admin</h2>
            <% if (request.getParameter("error") != null) { %>
        <p style="color: red;">Invalid name or password</p>
    <% } %>
  		<form action="LoginController" method="post">
        <label for="username">Name:</label>
        <input type="text" id="username" name="adname" required><br>
        <label for="password">Password:</label>
        <input type="password" id="password" name="adpassword" required><br>
        <input type="submit" value="Login">
    </form>
        </div>
       </div>
      </div>

 <%String name=request.getParameter("adname");
 	session.setAttribute("name",name);
 %>
    <script>
        var modal = document.getElementById("myModal");
        var btn = document.getElementById("btn");
        var span = document.getElementsByClassName("close")[0];
        btn.onclick = function() {
          modal.style.visibility = "visible";
        }
        span.onclick = function() {
          modal.style.visibility = "hidden";
        }
        window.onclick = function(event) {
          if (event.target == modal) {
            modal.style.visibility = "hidden";
          }
        }
        </script>

</body>
</html>