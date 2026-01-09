<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.*"%>
<%@ page import="model.Staff,model.StaffDAOAsscess"%>
<%@ page import="model.AdminDAOAsscess"%>
<%@ page import="model.Department"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="fontawesome/css/all.min.css">
    <link rel="stylesheet" href="modal.css">
    <title>Document</title>

    <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
    <script type="text/javascript">
      google.charts.load('current', {'packages':['corechart']});
      google.charts.setOnLoadCallback(drawChart);

      function drawChart() {

        var data = google.visualization.arrayToDataTable([
          ['Task', 'Hours per Day'],
          ['Work',     11],
          ['Eat',      2],
          ['Commute',  2],
          ['Watch TV', 2],
          ['Sleep',    7]
        ]);

        var options = {
          title: 'My Daily Activities'
        };

        var chart = new google.visualization.PieChart(document.getElementById('piechart'));

        chart.draw(data, options);
      }
    </script>
    <script type="text/javascript">
      google.charts.load('current', {'packages':['corechart']});
      google.charts.setOnLoadCallback(drawVisualization);

      function drawVisualization() {
        // Some raw data (not necessarily accurate)
        var data = google.visualization.arrayToDataTable([
          ['Month', 'Bolivia', 'Ecuador', 'Madagascar', 'Papua New Guinea', 'Rwanda', 'Average'],
          ['2004/05',  165,      938,         522,             998,           450,      614.6],
          ['2005/06',  135,      1120,        599,             1268,          288,      682],
          ['2006/07',  157,      1167,        587,             807,           397,      623],
          ['2007/08',  139,      1110,        615,             968,           215,      609.4],
          ['2008/09',  136,      691,         629,             1026,          366,      569.6]
        ]);

        var options = {
          title : 'Monthly Coffee Production by Country',
          vAxis: {title: 'Cups'},
          hAxis: {title: 'Month'},
          seriesType: 'bars',
          series: {5: {type: 'line'}}
        };

        var chart = new google.visualization.ComboChart(document.getElementById('chart_div'));
        chart.draw(data, options);
      }
    </script>

</head>
<body> 
	<%
	String myname=(String)session.getAttribute("name");
	%>
    <div class="header">
        <div class="uni"><img src="photo/ucs.png" alt="ucs"><h1>UCSMTLA</h1> </div>
        <div class="adProfile">
            <img src="photo/profile.png" alt="" class="adpicture">
           <i class="fa-solid fa-ellipsis-vertical  gg"></i>
        <div class="menuItem">
          <h3><i class="fa-regular fa-user"></i>&nbsp;<span><%=myname %></span></h3>
          <div><i class="fa-regular fa-image"></i><span>Upload Profile</span></div>
          <div  id="btn"><i class="fa-solid fa-shield-halved"></i><span>Change password</span></div>
          <div><i class="fa-solid fa-book"></i><span>Terms of Policy</span></div>
          <div><i class="fa-solid fa-question"></i>&nbsp;<span>About</span></div>
        </div>	

        </div>
        <div id="myModal" class="modal">
        <div class="modal-content">
          <span class="close"><i class="fa-solid fa-xmark"></i></span>
          <div class="pay-form">
            <h2>Login Form For Admin</h2>
            <%
              int AdId=1;
            session.setAttribute("AdId",AdId);
            if (request.getParameter("error") != null) { %>
        <p style="color: red;">Invalid name or password</p>
   			 <% } %>
  		<form action="updatePasswordController" method="post">
        <label for="username">Name:</label>
        <input type="text" id="username" name="adname" required><br>
        <label for="password">Password:</label>
        <input type="password" id="password" name="adpassword" required><br>
        <input type="submit" value="Login">
    </form>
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
        </script>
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
        <%
               	int step=0;
	          	  List<Staff> stalist=new AdminDAOAsscess().ListStaff();
			    	    for (Staff ss : stalist) {
			    	    	step++;
	            	}
	            	
			    	   int dept=0;
			    		List<Department> deptlist=new AdminDAOAsscess().ListDepartment();
			    				 for (Department dd : deptlist) {
			    					 dept++;
			    				 }
			    		%> 
       <div class="childTwo">
            <div class="dash">
              <div class="d1"><a href="dept.jsp">
                    <div><h1><%=dept %></h1></div>
                    <div><h2>Department</h2></div>
                    <div class="inf">more info</div>
                </a></div>
                <div class="d1"> <a href="adminList.jsp">
                    <div><h1><%=step%></h1></div>
                    <div><h2>staff</h2></div>
                    <div class="inf">more info</div></a>
                </div>
                <div class="d1"><a href="staffLeaveForm.jsp">
                    <div><h1>0</h1></div>
                    <div><h2>Leave Request</h2></div>
                    <div class="inf">more info</div></a>
                </div>
                <div class="d1">
                    <div><h1>$ 1234567</h1></div>
                    <div><h2>Salary paid</h2></div>
                    <div class="inf">more info</div>
                </div>
               
        </div>
        <div class="StaffStatus">
       
        <div id="chart_div" style="width: 500px; height: 300px;" class="barChart"></div>
        <div id="piechart" style="width: 500px; height: 300px;" class="pieChart"></div>

        </div>
        <div class="c-sf-tb">
          
          <table class="sf-tb">
            <tr>
            <th>First Name</th>
            <th>Last Name</th>
            <th>Points</th>
            <th>First Name</th>
            <th>Last Name</th>
            </tr>
            <tr>
            <td>Peter</td>
            <td>Griffin</td>
            <td>$100</td>
            <td>Peter</td>
            <td>Griffin</td>
            <td>$100</td>
            </tr>
            <tr>
            <td>Lois</td>
            <td>Griffin</td>
            <td>$150</td>
            <td>Lois</td>
            <td>Griffin</td>
            <td>$150</td>
            </tr>
            <tr>
            <td>Joe</td>
            <td>Swanson</td>
            <td>$300</td>
            <td>Joe</td>
            <td>Swanson</td>
            <td>$300</td>
            </tr>
            <tr>
            <td>Cleveland</td>
            <td>Brown</td>
            <td>$250</td>
            <td>Cleveland</td>
            <td>Brown</td>
            <td>$250</td>
            </tr>
          </table>
        </div>
        </div>
        </div>
        <!-- Admin Modal-->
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