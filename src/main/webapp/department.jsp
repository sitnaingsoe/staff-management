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
        <div class="formContainer"><form action="" class="searchBar">
            <input type="search" placeholder="Search" id="searchInput"> 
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
            <div class="logoContainer"><img src="photo/logo.png" alt="LoGo" class="bat"> <h1>Admin</h1></div>
            <div class="pt">
                <ul id="sd">
                 <a href="dashboard.jsp" class="loginPage"><li><i class="fa-brands fa-unity"></i><p class="login">Dashboard</p></li></a>
                 <a href="department.jsp" class="loginPage"><li><i class="fa-solid fa-building-user"></i><p class="login">Department</p></li></a>
                 <a href="staffList.jsp" class="loginPage"><li><i class="fa-solid fa-table"></i><p class="login">Staff List</p></li></a>        
                 <a href="staffLeave.jsp" class="loginPage"><li><i class="fa-solid fa-person"></i><p class="login">Leave List</p></li></a>
                 <a href="Home.jsp" class="loginPage"><li><i class="fa-solid fa-right-from-bracket"></i><p class="login">Logout</p><li></a>
                </ul>     
			</div>

        </div>
        <div class="childTwo">
            <div class="list">
            <div><h1>Department</h1></div>
            <div class="btnContainer"><button id="btn" class=""><i class="fa-solid fa-plus"></i>&nbsp;&nbsp;Add</button></div>
          </div>  
       
          
    <div id="myModal" class="modal">
        <div class="modal-content">
          <span class="close"><i class="fa-solid fa-xmark"></i></span>
          <div class="pay-form">
        <h2>Add New Department To Department List</h2>
  		  <form action="DepartmentController" method="post" class="toAdd">
        <label for="dname">Department Name:</label>
        <input type="text" id="dname" name="dname" required><br>
        <label for="build">Building:</label>
        <input type="text" id="build" name="build" required><br>
        <label for="budget">Budget:</label>
        <input type="text" id="budget" name="budget" required><br>
        <button type="submit" class="add-dept-btn">Add Department</button>
    </form>
        </div>
       </div>
      </div>
      
            <div class="dp">
                <h3>Manage Department</h3><br>
                <table class="sf-tb" id="sf-tb">
                    <tr>
                      <th>No</th>
                      <th>Department</th>
                      <th>Building</th>
                      <th>Budget</th>
                      <th>Action</th>            
                    </tr>
                  
                  <%int id=0;
		List<Department> deptlist=new AdminDAOAsscess().ListDepartment();
				 for (Department dd : deptlist) {
					 id++;
		%> 
                    <tr>
                       <td><%=id %></td>
                      <td><%=dd.getDeptname() %></td>
                      <td><%=dd.getBuilding() %></td>
                      <td><%=dd.getBudget() %></td>
                      <td><a href="updateDepartment.jsp?id=<%=dd.getDeptid() %>"><i class="fa-solid fa-pen-to-square"></i></a>&nbsp;</a>
                       <a href="DeleteDepartment.jsp?did=<%=dd.getDeptid() %>"><i class="fa-solid fa-trash-can"></i></a></td>
             
                    </tr>
                   
	  <% } %>
	  </table>
                </div>
        
      </div>
    </div>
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
        <script>
        var deptList=[];
        <% int i=0;
		List<Department> deptlist2=new AdminDAOAsscess().ListDepartment();
				 for (Department dd : deptlist2) {
					 i++;
		%> 
		 var dept<%= dd.getDeptid() %> = {
		            ID: <%= i %>,
		            Name: "<%=dd.getDeptname() %>",
		            Building: "<%=dd.getBuilding() %>",
		            Budget: "<%=dd.getBudget() %>"
		 };
	        deptList.push(dept<%= dd.getDeptid() %>);
	        <%
	            }
	        %> 
	        const TabelTag=	document.getElementById("sf-tb");
	        const searchInputTag = document.getElementById("searchInput");
	        
	        let filterProduct=[];
	        
	        searchInputTag.addEventListener("keyup", (event) => {
	        	console.log("test");
	            const searchText = event.target.value.toLowerCase();
	            filterProduct = deptList.filter((product) => {
	                return product.Name.toLowerCase().includes(searchText);
	            });
		
	            // Clear the existing rows in the table body
	            while (TabelTag.rows.length > 1) {
	                TabelTag.deleteRow(1);
	            }

	            const hasProductsToShow = filterProduct.length > 0;

	            if (hasProductsToShow) {
	                for (let i = 0; i < filterProduct.length; i++) {
	                    const row = TabelTag.insertRow(-1); // Insert a new row at the end of the table.
	                    
	                    // Insert cells (td) into the new row and set their content
	                    row.insertCell(0).textContent = filterProduct[i].ID;
	                    row.insertCell(1).textContent = filterProduct[i].Name;          
	                    row.insertCell(2).textContent = filterProduct[i].Building;
	                    row.insertCell(3).textContent = filterProduct[i].Budget;
	                    
	                    const actionCell = row.insertCell(-1);
	                    const updateLink = document.createElement("a");
	                    updateLink.href = "updateDepartment.jsp?id=" + filterProduct[i].ID;
	                    updateLink.innerHTML = '<i class="fa-solid fa-pen-to-square" style="margin-right:10px;"></i>';
	                    actionCell.appendChild(updateLink);

	                    const deleteLink = document.createElement("a");
	                    deleteLink.href = "DeleteDepartment.jsp?did=" + filterProduct[i].ID;
	                    deleteLink.innerHTML = '<i class="fa-solid fa-trash-can"></i>';
	                    actionCell.appendChild(deleteLink);
	                }
	            }
	            
	        });
        </script>
    	
    
 </body>
</html>