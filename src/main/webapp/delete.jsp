<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	
	    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Employee</title>
</head>
<body>
	<%@ page import="java.sql.*" %>
	<%@ include file="db.jsp" %>
	<%
	int id = Integer.parseInt(request.getParameter("id"));
	PreparedStatement ps = con.prepareStatement("DELETE FROM users WHERE id=?");
	ps.setInt(1, id);
	ps.executeUpdate();
	response.sendRedirect("view.jsp");
	%>


</body>
</html>