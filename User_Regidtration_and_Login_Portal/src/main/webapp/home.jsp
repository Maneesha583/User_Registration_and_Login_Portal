<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>

<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    margin: 0;
}

.header {
    background-color: #007bff;
    color: white;
    padding: 15px;
    text-align: center;
}

.navbar {
    background-color: #333;
    overflow: hidden;
}

.navbar a {
    float: left;
    color: white;
    text-decoration: none;
    padding: 14px 20px;
}

.navbar a:hover {
    background-color: #ddd;
    color: black;
}

.content {
    padding: 20px;
}

.footer {
    background-color: #333;
    color: white;
    text-align: center;
    padding: 10px;
    position: fixed;
    bottom: 0;
    width: 100%;
}
</style>

</head>
<body>

<div class="header">
    <h1>Welcome to My Project</h1>
</div>

<div class="navbar">
    <a href="home.jsp">Home</a>
    <a href="profile.jsp">Profile</a>
    <a href="about.jsp">About</a>
    <a href="LogoutServlet">Logout</a>
</div>

<div class="content">
    <h2>Hello User!</h2>
    <p>Welcome to the User Dashboard.</p>

    <h3>Features:</h3>
    <ul>
        <li>View Profile</li>
        <li>Manage Account</li>
        <li>Update Information</li>
        <li>Logout Securely</li>
    </ul>
</div>

<div class="footer">
    <p>&copy; 2026 My Project. All Rights Reserved.</p>
</div>


</body>
</html>
