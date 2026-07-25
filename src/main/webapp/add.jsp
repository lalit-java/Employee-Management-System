<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

    

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #8e44ad, #3498db);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
        overflow: hidden;
    }

    .glass-box {
        width: 420px;
        padding: 40px;
        background: rgba(255, 255, 255, 0.15);
        border-radius: 20px;
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        color: #fff;
        animation: slideUp 0.7s ease-in-out;
    }

    h2 {
        text-align: center;
        color: #fff;
        margin-bottom: 25px;
        text-shadow: 0 0 5px rgba(255,255,255,0.5);
    }

    input[type="text"],
    input[type="password"],
    input[type="email"],
    select {
        width: 100%;
        padding: 10px;
        border: none;
        border-radius: 10px;
        margin-bottom: 20px;
        background: rgba(255, 255, 255, 0.25);
        color: #fff;
        font-size: 15px;
        outline: none;
        transition: 0.3s;
    }

    input::placeholder {
        color: rgba(255,255,255,0.7);
    }

    input:focus {
        background: rgba(255, 255, 255, 0.35);
        box-shadow: 0 0 8px #fff;
    }

    input[type="radio"] {
        margin: 0 6px 0 10px;
    }

    input[type="submit"] {
        width: 100%;
        padding: 12px;
        background: linear-gradient(90deg, #9b59b6, #3498db);
        border: none;
        border-radius: 10px;
        color: #fff;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    input[type="submit"]:hover {
        background: linear-gradient(90deg, #6c3483, #2e86de);
        box-shadow: 0 0 10px rgba(255,255,255,0.7);
    }

    a {
        display: block;
        text-align: center;
        color: #fff;
        text-decoration: none;
        font-weight: 600;
        margin-top: 15px;
        text-shadow: 0 0 5px rgba(255,255,255,0.5);
    }

    a:hover {
        text-decoration: underline;
    }

    .success {
        text-align: center;
        color: #00ff8c;
        font-weight: 600;
        margin-top: 10px;
        text-shadow: 0 0 5px rgba(0,255,140,0.8);
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>

<div class="glass-box">
    <h2>Add New Employee</h2>
    <form method="post">
        Name: <input type="text" name="name" placeholder="Enter your name" required><br>
        Password: <input type="password" name="password" placeholder="Enter password" required><br>
        Email ID: <input type="email" name="emailId" placeholder="Enter email" required><br>
        Gender:
        <input type="radio" name="gender" value="Male" required>Male
        <input type="radio" name="gender" value="Female" required>Female<br><br>
        Country: <input type="text" name="country" placeholder="Enter country" required><br>
		Department: <input type="text" name="department" placeholder="Enter your department" required><br>
		Salary: <input type="text" name="salary" placeholder="Enter your salary" required><br>
		Contact: <input type="text" name="contact" placeholder="Enter your contact" required><br>
		Designation: <input type="text" name="designation" placeholder="Enter your designation" required><br>
        <input type="submit" value="Save">
    </form>

    <%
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

        if(name != null && password != null && emailId != null && gender != null && country != null && department != null && salary != null && contact != null && designation != null){
            PreparedStatement ps = con.prepareStatement("INSERT INTO users(name,password,emailId,gender,country,department,salary,contact,designation) VALUES(?,?,?,?,?,?,?,?,?)");
            ps.setString(1, name);
            ps.setString(2, password);
            ps.setString(3, emailId);
            ps.setString(4, gender);
            ps.setString(5, country);
			ps.setString(6, department);
			ps.setString(7, salary);
			ps.setString(8, contact);
			ps.setString(9, designation);
            ps.executeUpdate();
            out.println("<p class='success'>✅ Employee Added Successfully!</p>");
        }
    }
    %>

    <a href="index.jsp">← Back to Home</a>
</div>
</body>
</html>
