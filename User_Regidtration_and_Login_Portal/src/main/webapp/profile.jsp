<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String username = (String) session.getAttribute("username");

if(username == null){
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile Page</title>

<style>
body{
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
}

.container{
    width: 40%;
    margin: 80px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h1{
    color: #007bff;
    text-align: center;
}

.profile-info{
    margin-top: 30px;
    font-size: 18px;
}

.profile-info p{
    margin: 15px 0;
}

.btn{
    display: inline-block;
    background-color: #007bff;
    color: white;
    padding: 10px 20px;
    text-decoration: none;
    border-radius: 5px;
}

.btn:hover{
    background-color: #0056b3;
}
</style>
</head>
<body>

<div class="container">

    <h1>User Profile</h1>

    <div class="profile-info">
        <p><strong>Name :</strong> <%= username %></p>
        <p><strong>Status :</strong> Active</p>
        <p><strong>Role :</strong> User</p>
    </div>

    <br>

    <a href="home.jsp" class="btn">Back to Home</a>

</div>

</body>
</html>