<%--
Document   : register
Created on : Mar 9, 2026, 9:49:35 AM
Author     : Kp computer
--%>


<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="ejb.UserBean"%>
<%@page import="jakarta.ejb.EJB"%>

<%
    if(request.getAttribute("cities") == null){
        response.sendRedirect(request.getContextPath() + "/register");
        return;
    }
%>
<%
    List<String[]> cities = (List<String[]>) request.getAttribute("cities");
%>
<!DOCTYPE html>

<html>
<head>
<title>Register</title>

<style>

body{
font-family:Arial;
background:url("../images/fitness.jpg");
background-size:cover;
background-position:center;
background-repeat:no-repeat;

/* FIX START */
min-height:100vh;   /* instead of height */
margin:0;
display:flex;
justify-content:center;
align-items:center;
padding:20px 0;   /* top & bottom space */
overflow:auto;    /* allow scroll */
/* FIX END */
}


/* FORM CONTAINER */

.container{
width:550px;   /* increased width */
background:white;
padding:30px;
border-radius:10px;
box-shadow:0px 0px 10px gray;
animation: formAppear 1.5s ease;
}

/* INPUT FIELDS */

input, select{
width:100%;   /* FIXED (removed 93%) */
padding:10px;
margin-top:5px;
box-sizing:border-box;  /* important */
}

input:focus, select:focus{
border:2px solid #3B82F6;
outline:none;
box-shadow:0 0 8px rgba(59,130,246,0.6);
}

/* BUTTON */

button{
background:#3B82F6;
color:white;
padding:10px;
border:none;
width:100%;
margin-top:15px;
cursor:pointer;
transition: all 0.3s ease;
}

button:hover{
background:#2563EB;
transform: scale(1.05);
}

/* ROW LAYOUT */

.row{
display:flex;
gap:15px;  /* better spacing */
margin-bottom:15px;
}

.col{
flex:1;
}

/* ANIMATION */

@keyframes formAppear{
0%{
opacity:0;
transform: translateY(-40px);
}
100%{
opacity:1;
transform: translateY(0);
}
}

</style>

</head>

<body>
    
    <body>

<%
String msg = request.getParameter("msg");
if(msg != null){
%>

<script>
    <% if(msg.equals("success")){ %>
        alert("Registration Successful!");
        window.location = "index.jsp";
    <% } else { %>
        alert("Registration Failed!");
    <% } %>
</script>

<%
}
%>


<div class="container">

<h2>User Registration</h2>

<form action="${pageContext.request.contextPath}/register" method="post">


Name:<br> 
<input type="text" name="name"><br><br>

Email:<br> 
<input type="email" name="email"><br><br>

Password:<br> 
<input type="password" name="password"><br><br>

<!-- Gender + Age -->
<div class="row">
    <div class="col">
        Gender:<br>
        <select name="gender">
            <option value="">Select Gender</option>
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select>
    </div>

    <div class="col">
        Age:<br>
        <input type="number" name="age">
    </div>
</div>

<!-- Height + Weight -->
<div class="row">
    <div class="col">
        Height (cm):<br>
        <input type="text" name="height">
    </div>

    <div class="col">
        Weight (kg):<br>
        <input type="text" name="weight">
    </div>
</div>

Phone:<br>
<input type="text" name="phone"><br><br>

City:<br>
<select name="city_id" required>
    <option value="">Select City</option>

    <%
        if(cities != null){
            for(String[] city : cities){
    %>
        <option value="<%=city[0].trim()%>"><%=city[1]%></option>
    <%
            }
        }
    %>
</select>
<br><br>

<button type="submit">Register</button>

<p style="text-align:center; margin-top:10px; font-size:16px; color:#555;">
    Already have an account? 
    <a href="login.jsp" style="color:#3B82F6; text-decoration:none; font-weight:bold;">Sign In</a>
</p>

</form>

</div>

</body>
</html>
