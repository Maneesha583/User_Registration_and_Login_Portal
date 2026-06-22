<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>

<style>
body{
    font-family: Arial, sans-serif;
    background-color: #f2f2f2;
}

.container{
    width: 350px;
    margin: 100px auto;
    background-color: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h2{
    text-align: center;
    color: #007bff;
}


input[type=email], input[type=password]{
    width: 100%;
    padding: 10px;
    margin: 8px 0;
}

input[type=submit]{
    width: 100%;
    padding: 10px;
    background-color: #007bff;
    color: white;
    border: none;
    cursor: pointer;
}

input[type=submit]:hover{
    background-color: #0056b3;
}

a{
    text-decoration: none;
}
</style>
</head>
<body>

<div class="container">

<h2>User Login</h2>

<form action="login" method="post">

    Email:
    <input type="email" name="tbEmail" required><br><br>

    Password:
    <input type="password" name="tbPass" required><br><br>

    <input type="submit" value="Login">

</form>

<br>

<p>New User? <a href="register.jsp">Register Here</a></p>

</div>

</body>
</html>
