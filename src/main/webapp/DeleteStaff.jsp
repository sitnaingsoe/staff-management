 <%@page import="model.AdminDAOAsscess" %>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
  
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%
int did=Integer.parseInt(request.getParameter("sid"));

new AdminDAOAsscess().DeleteStaffByid(did);
%>
<jsp:forward page="staffList.jsp"></jsp:forward>
</body>
</html>