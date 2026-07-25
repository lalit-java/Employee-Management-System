<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employee</title>

<style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

    body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #8e44ad, #3498db);
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        margin: 0;
        color: #fff;
    }

    h2 {
        margin-bottom: 20px;
        font-size: 28px;
        text-shadow: 0 0 10px rgba(255,255,255,0.6);
    }

    a {
        text-decoration: none;
        color: #fff;
        font-weight: 600;
        background: linear-gradient(90deg, #9b59b6, #3498db);
        padding: 10px 20px;
        border-radius: 10px;
        transition: 0.3s;
        box-shadow: 0 0 10px rgba(255,255,255,0.2);
    }

    a:hover {
        background: linear-gradient(90deg, #6c3483, #2e86de);
        box-shadow: 0 0 15px rgba(255,255,255,0.5);
        transform: scale(1.05);
    }

    table {
        width: 90%;
        border-collapse: collapse;
        margin-top: 25px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 15px;
        overflow: hidden;
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        animation: fadeIn 0.7s ease-in-out;
    }

    th, td {
        padding: 12px 15px;
        text-align: center;
        border-bottom: 1px solid rgba(255,255,255,0.2);
    }

    th {
        background: rgba(255,255,255,0.2);
        font-weight: 600;
        color: #fff;
    }

    tr:hover {
        background: rgba(255, 255, 255, 0.2);
        transition: 0.3s;
    }

    .actions a {
        padding: 5px 10px;
        border-radius: 6px;
        font-size: 14px;
    }

    .actions a:first-child {
        background: linear-gradient(90deg, #27ae60, #2ecc71);
        margin-right: 5px;
    }

    .actions a:first-child:hover {
        background: linear-gradient(90deg, #219150, #27ae60);
    }

    .actions a:last-child {
        background: linear-gradient(90deg, #e74c3c, #c0392b);
    }

    .actions a:last-child:hover {
        background: linear-gradient(90deg, #c0392b, #96281b);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

</style>
</head>

<body>
    <h2>All Employees</h2>
    <a href="add.jsp">➕ Add Employee</a>
    
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Password</th>
            <th>Email ID</th>
            <th>Gender</th>
            <th>Country</th>
			<th>Department</th>
			<th>Salary</th>
			<th>Contact</th>
			<th>Designation</th>
            <th>Action</th>
        </tr>
        <%
            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM users");
            while(rs.next()){
        %>
        <tr>
            <td><%=rs.getInt("id")%></td>
            <td><%=rs.getString("name")%></td>
            <td><%=rs.getString("password")%></td>
            <td><%=rs.getString("emailId")%></td>
            <td><%=rs.getString("gender")%></td>
            <td><%=rs.getString("country")%></td>
			<td><%=rs.getString("department")%></td>
			<td><%=rs.getString("salary")%></td>
			<td><%=rs.getString("contact")%></td>
			<td><%=rs.getString("designation")%></td>
            <td class="actions">
                <a href="edit.jsp?id=<%=rs.getInt("id")%>">Edit</a>
                <a href="delete.jsp?id=<%=rs.getInt("id")%>">Delete</a>
				
            </td>
        </tr>
        <% } %>
    </table>

</body>
</html>
