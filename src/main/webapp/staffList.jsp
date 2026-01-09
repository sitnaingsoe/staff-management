<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.*"%>
<%@ page import="model.Staff,model.StaffDAOAsscess"%>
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
        <div class="formContainer">
        <form action="" class="searchBar">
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
        <div class="childTwo" id="childTwo">
        <div class="list">
            <div><h1>Staff</h1></div>
          </div>          
            <table class="staffListTb sf-tb" id="sf-tb">
                <tr>
                  <th>ID</th>
                  <th>Name</th>
                  <th>Email</th>
                  <th>Date of Birth</th>
                  <th>Address</th>
                  <th>Phone</th>
                  <th>Gender</th>
                  <th>Status</th>
                  <th>Religion</th>
                  <th>Department</th>
                  <th>Position</th>
                  <th>Salary</th>
                  <th>Date Hired</th>
                  <th>Experience</th>
                  <th>Action</th>
                </tr>
                 
               <%
               	int id=0;
	          	  List<Staff> stalist=new AdminDAOAsscess().ListStaff();
			    	    for (Staff ss : stalist) {
			    	    	id++;
	            	%>
                <tr>
                  <td><%=id%></td>
                 <td><%=ss.getSname() %></td>
                  <td><%=ss.getEmail() %></td>
                  <td><%=ss.getDob() %></td>
                  <td><%=ss.getAddress() %></td>
                  <td><%=ss.getPhone() %></td>
                  <td><%=ss.getGender() %></td>
                 <td><%=ss.getStatus() %></td>
                 <td><%=ss.getReligion() %></td>
                  <td><%=ss.getDeptname() %></td>
                  <td><%=ss.getPosition() %></td>
                  <td><%=ss.getSalary() %></td>
                  <td><%=ss.getDatehired() %></td>
                  <td><%=ss.getExperience() %></td>
                   <td><a href="SendMail.jsp?sid=<%=ss.getSid() %>"><i class="fa-solid fa-paper-plane" ></i></a>&nbsp;
                       <a href="DeleteStaff.jsp?sid=<%=ss.getSid() %>"><i class="fa-solid fa-trash-can"></i>
                      </a></td>
                </tr>
                <% } %>
             
            </table>

           
      
        </div>    
      </div>  
]<script>
        var staffList = [];
        <%	int i=0;
            List<Staff> stalist1 = new AdminDAOAsscess().ListStaff();
            for (Staff ss : stalist1) {
            	i++;
        %>
        var staff<%= ss.getSid() %> = {
            ID: <%= i %>,
            Name: "<%=ss.getSname() %>",
            Email: "<%=ss.getEmail() %>",
            DateOfBirth: "<%=ss.getDob() %>",
            Address: "<%=ss.getAddress() %>",
            Phone: "<%=ss.getPhone() %>",
            Gender: "<%=ss.getGender() %>",
            Status: "<%=ss.getStatus() %>",
            Religion: "<%=ss.getReligion() %>",
            Department: "<%=ss.getDeptname() %>",
            Position:"<%=ss.getPosition()%>",
            Salary: <%=ss.getSalary() %>,
            DateHired: "<%=ss.getDatehired() %>",
            Experience: "<%=ss.getExperience() %>"
        };
        staffList.push(staff<%= ss.getSid() %>);
        <%
            }
        %>
       
        const TabelTag=	document.getElementById("sf-tb");
        const searchInputTag = document.getElementById("searchInput");
        
        
        let filterProduct=[];
        
        	searchInputTag.addEventListener("keyup", (event) => {
        	console.log("Test");
            const searchText = event.target.value.toLowerCase();
            filterProduct = staffList.filter((product) => {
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
                    row.insertCell(2).textContent = filterProduct[i].Email;
                    row.insertCell(3).textContent = filterProduct[i].DateOfBirth;
                    row.insertCell(4).textContent = filterProduct[i].Address;
                    row.insertCell(5).textContent = filterProduct[i].Phone;
                    row.insertCell(6).textContent = filterProduct[i].Gender;
                    row.insertCell(7).textContent = filterProduct[i].Status;
                    row.insertCell(8).textContent = filterProduct[i].Religion;
                    row.insertCell(9).textContent = filterProduct[i].Department;
                    row.insertCell(10).textContent = filterProduct[i].Position;  // Add more cells for additional data fields
                    row.insertCell(11).textContent = filterProduct[i].Salary;
                    row.insertCell(12).textContent = filterProduct[i].DateHired;
                    row.insertCell(13).textContent = filterProduct[i].Experience;
                    
                    // Create a cell for the action links
                    const actionCell = row.insertCell(-1);
                    const updateLink = document.createElement("a");
                    updateLink.href = ".jsp?sid=" + filterProduct[i].ID;
                    updateLink.innerHTML = '<i class="fa-solid fa-paper-plane" style="margin-right:10px;"></i>';
                    actionCell.appendChild(updateLink);

                    const deleteLink = document.createElement("a");
                    deleteLink.href = "DeleteStaff.jsp?sid=" + filterProduct[i].ID;
                    deleteLink.innerHTML = '<i class="fa-solid fa-trash-can"></i>';
                    actionCell.appendChild(deleteLink);
                }
            }

        });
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