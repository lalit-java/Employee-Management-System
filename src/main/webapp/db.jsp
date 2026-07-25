<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	<%@ page import="java.sql.*" %>
	<%
	Connection con = null;
	try {
	    Class.forName("com.mysql.cj.jdbc.Driver");
	    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jsp", "root", "root");
	} catch(Exception e) {
	    out.println("DB Error: " + e);
	}
	%>
