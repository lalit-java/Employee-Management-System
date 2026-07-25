<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #8e44ad, #3498db);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: #fff;
        margin: 0;
    }

    .form-container {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 15px;
        padding: 40px 50px;
        width: 400px;
        box-shadow: 0 8px 32px rgba(0,0,0,0.3);
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        text-align: center;
        animation: fadeIn 0.7s ease-in-out;
    }

    h2 {
        margin-bottom: 20px;
        text-shadow: 0 0 10px rgba(255,255,255,0.5);
    }

    input[type="text"],
    input[type="password"],
    input[type="emailId"],
    input[type="email"],
    input[type="radio"],
    input[type="text"]:focus,
    input[type="password"]:focus {
        width: 90%;
        padding: 10px;
        border: none;
        outline: none;
        border-radius: 8px;
        background: rgba(255,255,255,0.15);
        color: #fff;
        margin: 8px 0;
    }

    input::placeholder {
        color: rgba(255,255,255,0.8);
    }

    label {
        display: block;
        text-align: left;
        margin: 5px 0;
        font-weight: 500;
    }

    input[type="submit"] {
        width: 100%;
        background: linear-gradient(90deg, #9b59b6, #3498db);
        border: none;
        padding: 10px;
        border-radius: 10px;
        font-size: 16px;
        color: #fff;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 10px;
    }

    input[type="submit"]:hover {
        background: linear-gradient(90deg, #6c3483, #2e86de);
        box-shadow: 0 0 15px rgba(255,255,255,0.5);
        transform: scale(1.05);
    }

    a {
        display: inline-block;
        margin-top: 15px;
        color: #fff;
        text-decoration: none;
        background: linear-gradient(90deg, #e67e22, #d35400);
        padding: 8px 15px;
        border-radius: 10px;
        transition: 0.3s;
    }

    a:hover {
        background: linear-gradient(90deg, #ca6f1e, #873600);
        box-shadow: 0 0 15px rgba(255,255,255,0.4);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

<div class="form-container">
    <h2>Edit Employee</h2>
    <%
    int id = Integer.parseInt(request.getParameter("id"));
    PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();
    if(rs.next()){
    %>
    <form method="post">
        <input type="hidden" name="id" value="<%=id%>">
        <label>Name:</label>
        <input type="text" name="name" value="<%=rs.getString("name")%>">

        <label>Password:</label>
        <input type="password" name="password" value="<%=rs.getString("password")%>">

        <label>Email ID:</label>
        <input type="email" name="emailId" value="<%=rs.getString("emailId")%>">

        <label>Gender:</label>
        <input type="radio" name="gender" value="Male" <%=rs.getString("gender").equals("Male")?"checked":""%>> Male
        <input type="radio" name="gender" value="Female" <%=rs.getString("gender").equals("Female")?"checked":""%>> Female

        <label>Country:</label>
        <input type="text" name="country" value="<%=rs.getString("country")%>">
		
		<label>Department:</label>
		       <input type="text" name="department" value="<%=rs.getString("department")%>">
			   
			   <label>Salary:</label>
			          <input type="text" name="salary" value="<%=rs.getString("salary")%>">
					  
					  <label>Contact:</label>
					         <input type="text" name="contact" value="<%=rs.getString("contact")%>">
							 
							 <label>Designation:</label>
							        <input type="text" name="designation" value="<%=rs.getString("designation")%>">

        <input type="submit" value="Update">
    </form>
    <%
    }
    if(request.getMethod().equalsIgnoreCase("POST")){
        String name = request.getParameter("name");
        String password = request.getParameter("password");
        String emailId = request.getParameter("emailId");
        String gender = request.getParameter("gender");
        String country = request.getParameter("country");
		String department = request.getParameter("department");
				String salary = request.getParameter("salary");
				String contact = request.getParameter("contact");
				String designation = request.getParameter("designation");

        PreparedStatement ps2 = con.prepareStatement("UPDATE users SET name=?, password=?, emailId=?, gender=?, country=?, department=?, salary=?, contact=?, designation=? WHERE id=?");
        ps2.setString(1, name);
        ps2.setString(2, password);
        ps2.setString(3, emailId);
        ps2.setString(4, gender);
        ps2.setString(5, country);
        ps2.setInt(6, id);
		ps2.setString(7, department);
		ps2.setString(8, salary);
		ps2.setString(9, contact);
		ps2.setString(10, designation);
		
        ps2.executeUpdate();

        out.println("<p style='color:lime;'>Updated successfully!</p>");
    }
    %>
    <a href="view.jsp">← Back to List</a>
</div>

</body>
</html>
