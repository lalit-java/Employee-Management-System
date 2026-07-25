<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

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
    }

    .container {
        background: rgba(255, 255, 255, 0.15);
        padding: 50px 60px;
        border-radius: 20px;
        backdrop-filter: blur(10px);
        -webkit-backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
        text-align: center;
        color: #fff;
        animation: fadeIn 0.7s ease-in-out;
    }

    h2 {
        font-size: 28px;
        margin-bottom: 30px;
        text-shadow: 0 0 8px rgba(255, 255, 255, 0.6);
    }

    a {
        display: inline-block;
        text-decoration: none;
        color: #fff;
        background: linear-gradient(90deg, #9b59b6, #3498db);
        padding: 12px 30px;
        margin: 10px;
        border-radius: 10px;
        font-weight: 600;
        transition: all 0.3s ease;
        box-shadow: 0 0 10px rgba(255,255,255,0.2);
    }

    a:hover {
        background: linear-gradient(90deg, #6c3483, #2e86de);
        box-shadow: 0 0 15px rgba(255,255,255,0.5);
        transform: scale(1.05);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

</head>
<body>
    <div class="container">
        <h2>Employee Management System </h2>
        <a href="add.jsp">➕ Add New Employee</a>
        <a href="view.jsp">📋 View All Employee</a>
    </div>
</body>
</html>
