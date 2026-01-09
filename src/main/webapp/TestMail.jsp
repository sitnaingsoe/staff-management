<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<body>
    <form action="SendEmailController" method="post">
    	
        <label for="studentEmails">Student Email:</label>
        <input type="text" name="studentEmails"><br><br>
        
        <label for="subject">Subject:</label>
        <input type="text" name="subject"><br><br>
        
        <label for="messageContent">Message:</label><br>
        <textarea name="messageContent" rows="4" cols="50"></textarea><br><br>
        
        <input type="submit" value="Send Email">
    </form>
</body>
</html>