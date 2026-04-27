<!DOCTYPE html>

<html>
<head>
    <title>Admin Login - BodyFit</title>
<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        background: url('<%= request.getContextPath() %>/images/gym.jpg') no-repeat center center/cover;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
            /*background: linear-gradient(to right, #1e3c72, #2a5298);}*/

    .login-container {
        background: white;
        padding: 30px;
        border-radius: 10px;
        width: 320px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.3);
        text-align: center;
    }

    .login-container h2 {
        margin-bottom: 20px;
        color: #2c3e50;
    }

    .login-container input {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border-radius: 5px;
        border: 1px solid #ccc;
        outline: none;
    }

    .login-container input:focus {
        border-color: #2a5298;
    }

    .login-container button {
        width: 100%;
        padding: 10px;
        background: #2a5298;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-weight: bold;
    }

    .login-container button:hover {
        background: #1e3c72;
    }

    .error {
        color: red;
        margin-top: 10px;
    }

    .brand {
        font-size: 22px;
        font-weight: bold;
        margin-bottom: 5px;
        color: #1e3c72;
    }

    .subtitle {
        font-size: 14px;
        color: gray;
        margin-bottom: 15px;
    }
</style>
</head>
<body>
<div class="login-container">

<div class="brand">?BodyFit Admin</div>
<div class="subtitle">Gym Management System</div>
<h2>Login</h2>
<form action="<%= request.getContextPath() %>/AdminLoginServlet" method="post">
    <input type="text" name="username" placeholder="Username" autocomplete="true" required>
    <input type="password" name="password" placeholder="Password" autocomplete="true" required>
    <button type="submit">Login</button>

</form>
<%
if(request.getParameter("error") != null){
%>
    <div class="error">Invalid credentials</div>
<%
}
%>
</div>
</body>
</html>