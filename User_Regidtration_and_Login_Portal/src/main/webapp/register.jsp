<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Page</title>

<style>
body{
    font-family: Arial, sans-serif;
    background-color: #f2f2f2;
}

.container{
    width: 400px;
    margin: 80px auto;
    background: white;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0px 0px 10px gray;
}

h2{
    text-align: center;
    color: green;
}

input{
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    box-sizing: border-box;
}

input[type=submit]{
    background-color: green;
    color: white;
    border: none;
    cursor: pointer;
}

input[type=submit]:hover{
    background-color: darkgreen;
}

a{
    text-decoration: none;
    color: blue;
}
</style>

</head>
<body>

<div class="container">

<h2>User Registration</h2>

<form action="register" method="post">

    User Name:
    <input type="text" name="tbName" required>

    Email:
    <input type="email" name="tbEmail" required>

    Password:
    <input type="password" name="tbPass" required>

    Confirm Password:
    <input type="password" name="tbCPass" required>

    <br><br>

    <input type="submit" value="Register">

</form>

<br>

Already have an account?
<a href="login.jsp">Login Here</a>

</div>

</body>
</html>