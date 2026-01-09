<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
 <h1>NRC Upload</h1>
    <form action="ImageController"  method="post" enctype="multipart/form-data">
              
        <label for="nrc">Upload Front of NRC:</label>
        <input type="file" name="photo" accept="image/*"><br><br>
        
        <input type="submit" name="test" value="Upload NRC">
    </form>
    
    <%
    if(request.getParameter("test")!=null){
    	out.println("NRC uploaded successfully!<br>");
     String image=(String)request.getAttribute("imagename");
       
    
    %>
     <iframe src="http://localhost:8080/upload/<%=image%>" width="800" height="600"></iframe>
    <%} %>
</body>
</html>