<%-- 
    Document   : login
    Created on : Mar 26, 2026, 8:29:33 AM
    Author     : Kp computer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String emailValue = "";
String passwordValue = "";

Cookie[] cookies = request.getCookies();

if(cookies != null){
    for(Cookie c : cookies){
        if(c.getName().equals("email")){
            emailValue = c.getValue();
        }
        if(c.getName().equals("password")){
            passwordValue = c.getValue();
        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>

body{
font-family:Arial;
background:url("../images/fitness.jpg");
background-size:cover;
background-position:center;
background-repeat:no-repeat;

min-height:100vh;
margin:0;
display:flex;
justify-content:center;
align-items:center;
padding:20px;
}

/* CONTAINER */

.container{
width:450px;
background:white;
padding:35px;
border-radius:12px;
box-shadow:0px 0px 15px rgba(0,0,0,0.2);
}

/* HEADING */

h2{
margin-bottom:20px;
}

/* INPUT */

input{
width:100%;
padding:12px;
margin-top:8px;
margin-bottom:15px;
box-sizing:border-box;
border:1px solid #ccc;
border-radius:5px;
transition:0.3s;
}

input:focus{
border:2px solid #3B82F6;
outline:none;
box-shadow:0 0 8px rgba(59,130,246,0.4);
}

/* BUTTON */

button{
width:100%;
padding:12px;
margin-top:10px;
background:#3B82F6;
color:white;
border:none;
border-radius:5px;
font-size:16px;
cursor:pointer;
transition:0.3s;
}

button:hover{
background:#2563EB;
transform:scale(1.03);
}

/* LABEL */

label{
font-weight:bold;
}

/* FIX CHECKBOX */
input[type="checkbox"]{
    width:auto;
    margin-right:8px;
    transform: translateY(1px); /* alignment fix */
}

/* ALIGN REMEMBER ME */
.remember{
    display:flex;
    align-items:center;
    gap:8px;
    margin-top:10px;
}

.remember label{
    margin:0;
    line-height:1;
}

</style>

</head>

<body>
    
    <%
String msg = request.getParameter("msg");
if(msg != null){
%>

<script>
    <% if(msg.equals("success")){ %>
        alert("Login Successful!");
        window.location = "success.jsp";
    <% } else { %>
        alert("Login Failed!");
        window.location = "error.jsp";
    <% } %>
</script>

<%
}
%>


<div class="container">

<h2>Login</h2>

<form action="${pageContext.request.contextPath}/login" method="post">

<label>Email:</label>
<input type="email" name="email" value="<%=emailValue%>" placeholder="Enter your email" required>

<label>Password:</label>
<input type="password" name="password" value="<%=passwordValue%>" placeholder="Enter your password" required>

<!-- REMEMBER ME -->
<div class="remember">
    <input type="checkbox" name="remember">
    <label>Remember Me</label>
</div>
<br>

<button type="submit">Login</button>

<p style="text-align:center; margin-top:10px; font-size:16px; color:#555;">
   Don't Create an account? 
    <a href="login.jsp" style="color:#3B82F6; text-decoration:none; font-weight:bold;">Sign UP</a>
</p>
</form>
</div>

</body>
</html>
