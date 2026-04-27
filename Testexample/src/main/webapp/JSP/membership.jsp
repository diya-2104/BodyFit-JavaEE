<%-- 
    Document   : membership
    Created on : Apr 24, 2026, 7:58:03 AM
    Author     : Kp computer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = user.getName();
    String email = user.getEmail();
    
     String activePlan = (String) session.getAttribute("userPlan");
%>

<!DOCTYPE html>
<html>
<head>
  <title>Profile | FitTrack Workout Manager</title>
    
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
    --primary-blue: #3B82F6;
    --sidebar-bg: #111111;
    --sidebar-hover: #1f1f1f;
    --text-main: #111827;
    --text-muted: #9ca3af;
    --bg-light: #f9fafb;
    --white: #ffffff;
    
     --card-bg: #111827;
    --green: #22c55e;
    --blue: #3B82F6;
    --red: #ef4444;
}

body {
    font-family: 'Inter', sans-serif;
    margin: 0;
    display: flex;
    background-color: #f5f5f5;
    min-height: 100vh;
}

/* --- Sidebar Navigation (UPDATED LIKE WORKOUT PAGE) --- */
.sidebar {
    width: 260px;
    background: var(--sidebar-bg);
    padding: 24px;
    display: flex;
    flex-direction: column;
    color: var(--white);
    
    /* Change these lines */
    position: fixed; 
    top: 0;
    left: 0;
    bottom: 0;
    height: 100vh;
    box-sizing: border-box;
    z-index: 1000;
}

.logo {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 40px;
        }

        .logo i {
            background: var(--primary-blue);
            color: var(--white);
            padding: 10px;
            border-radius: 10px;
            font-size: 18px;
        }

        .logo b { font-size: 20px; letter-spacing: -0.5px; }

/* MENU LABEL */
.nav-group-label {
    color: #4b5563;
    font-size: 11px;
    font-weight: 700;
    margin: 20px 0 12px 10px;
    text-transform: uppercase;
    letter-spacing: 1px;
}

/* MENU ITEMS */
.nav-item {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 12px 16px;
    border-radius: 10px;
    color: var(--text-muted);
    text-decoration: none;
    margin-bottom: 4px;
    transition: all 0.2s ease;
    font-size: 15px;
}

.nav-item:hover {
    background: var(--sidebar-hover);
    color: var(--white);
}

.nav-item.active {
    background: var(--primary-blue);
    color: var(--white);
    font-weight: 600;
}

/* FOOTER PROFILE */
.sidebar-footer {
    margin-top: auto;
    padding-top: 20px;
    border-top: 1px solid #333;
    display: flex;
    align-items: center;
    gap: 12px;
}

.sidebar-footer .avatar-circle {
    width: 36px;
    height: 36px;
    font-size: 16px;
    margin: 0;
    background: var(--primary-blue);
    color: white;
}
.profile-section {
    margin-top: auto;
    position: relative;
}

.popup-menu {
    position: absolute;
    bottom: 70px;
    left: 0;
    width: 100%;
    background: #1f1f1f;
    border-radius: 12px;
    border: 1px solid #333;
    box-shadow: 0 10px 25px rgba(0,0,0,0.5);
    padding: 8px;
    display: none;
    z-index: 100;
}

.popup-item {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 10px;
    text-decoration: none;
    color: #9ca3af;
    font-size: 14px;
    border-radius: 8px;
}

.popup-item:hover {
    background: #333;
    color: white;
}

.popup-item.logout {
    color: #ef4444;
    border-top: 1px solid #333;
    margin-top: 5px;
}


/* --- Main Content Layout --- */
.content-area {
    flex-grow: 1;
    padding: 48px;
    overflow-y: auto;
}

.page-header { margin-bottom: 32px; }
.page-header p { color: var(--text-muted); margin: 4px 0 0 0; }

.profile-card {
    max-width: 800px;
    border: 1px solid #e5e7eb;
    border-radius: 16px;
    background: #fff;
    padding: 32px;
}

.section-title {
    font-size: 1.25rem;
    font-weight: 700;
    margin-bottom: 24px;
    padding-bottom: 16px;
    border-bottom: 1px solid #e5e7eb;
}

.user-intro {
    display: flex;
    align-items: center;
    margin-bottom: 32px;
}

.avatar-circle {
    width: 80px;
    height: 80px;
    background: #f0f0f0;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 32px;
    margin-right: 20px;
}

/* MAIN */
.main {
    margin-left: 260px;
    padding: 40px;
    width: 100%;
    
     /* 🔥 ADD THIS */
    background: #f3f4f6; /* light gray like UI */
    min-height: 100vh;
}

/* TITLE */
.title {
    font-size: 32px;
    font-weight: bold;
    margin-bottom: 30px;
    color: #111827;
}

/* PLANS */
.plan-container {
    display: flex;
    gap: 25px;
    flex-wrap: wrap;
}

.plan-card {
    flex: 1;
    min-width: 260px;
    background: var(--card-bg);
    color: white;
    border-radius: 16px;
    padding: 25px;
    text-align: center;
    transition: 0.3s;
    
     /* 🔥 ADD THIS */
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

.plan-card:hover {
    transform: translateY(-8px);
}

/* COLORS */
.basic { border-top: 5px solid var(--green); }
.standard { border-top: 5px solid var(--blue); }
.premium { border-top: 5px solid var(--red); }

/* PRICE */
.price {
    font-size: 36px;
    margin: 15px 0;
}

/* FEATURES */
.features {
    text-align: left;
    margin: 20px 0;
}

.features li {
    margin-bottom: 10px;
}

/* BUTTON */
.btn {
    padding: 12px 20px;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    color: white;
    font-weight: bold;
}

.btn-green { background: var(--green); }
.btn-blue { background: var(--blue); }
.btn-red { background: var(--red); }



</style>
</head>

<body>

<!-- SIDEBAR -->
 <aside class="sidebar">
        <div class="logo">
            <i class="fas fa-fire"></i>
            <div class="logo-text">
                <b>FitTrack</b><br>
                <small style="color:var(--text-muted)">Workout Manager</small>
            </div>
        </div>

       <nav class="nav-menu">
    <div class="nav-group-label">Main Menu</div>
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-item"><i class="fas fa-th-large"></i>Dashboard</a>
    <a href="${pageContext.request.contextPath}/workouts" class="nav-item"><i class="fas fa-dumbbell"></i>Workouts</a>
    <a href="${pageContext.request.contextPath}/profile" class="nav-item"><i class="fas fa-user"></i>Profile</a>
    <a href="${pageContext.request.contextPath}/review" class="nav-item"><i class="fas fa-cog"></i>Review</a>
    <a href="${pageContext.request.contextPath}/membership" class="nav-item active">
        <i class="fas fa-id-card"></i> Membership
    </a>
</nav>
       <div class="profile-section">

    <!-- POPUP MENU -->
    <div class="popup-menu" id="profilePopup">
       <a href="<%= request.getContextPath() %>/profile" class="popup-item">
    <i class="far fa-user"></i> Profile
</a>

<a href="<%= request.getContextPath() %>/review" class="popup-item">
    <i class="fas fa-cog"></i> Review
</a>
<a href="<%= request.getContextPath() %>/logout" class="popup-item logout">
    <i class="fas fa-sign-out-alt"></i> Sign Out
</a>  
    </div>

    <!-- TRIGGER -->
    <div class="sidebar-footer" onclick="togglePopup()" style="cursor:pointer;">
        <div class="avatar-circle">👤</div>
        <div style="overflow:hidden;">
            <div style="font-weight:600; font-size:14px;"><%= name %></div>
            <div style="font-size:12px; color:#888;"><%= email %></div>
        </div>
    </div>

</div>
    </aside>


<!-- MAIN -->
<div class="main">

    <div class="title">💪 Membership Plans</div>

    <div class="plan-container">

        <!-- BASIC -->
        <div class="plan-card basic">
            <h3>Basic</h3>
            <div class="price">₹499/month</div>

            <ul class="features">
                <li>✔ Basic Workouts</li>
                <li>✔ Limited Diet Plan</li>
                <li>✔ Community Access</li>
            </ul>

          <%
if("Basic".equals(activePlan)){
%>
    <button class="btn btn-green" disabled>Active Plan ✅</button>
<%
}else{
%>
    <form action="<%= request.getContextPath() %>/createOrder" method="POST">
        <input type="hidden" name="plan" value="Basic">
        <input type="hidden" name="amount" value="499">
        <button class="btn btn-green">Choose Plan</button>
    </form>
<%
}
%>

        </div>

        <!-- STANDARD -->
        <div class="plan-card standard">
            <h3>Standard</h3>
            <div class="price">₹999/month</div>

            <ul class="features">
                <li>✔ All Workouts</li>
                <li>✔ Personalized Diet</li>
                <li>✔ Progress Tracking</li>
            </ul>

           <%
if("Standard".equals(activePlan)){
%>
    <button class="btn btn-blue" disabled>Active Plan ✅</button>
<%
}else{
%>
    <form action="<%= request.getContextPath() %>/createOrder" method="POST">
        <input type="hidden" name="plan" value="Standard">
        <input type="hidden" name="amount" value="999">
        <button class="btn btn-blue">Choose Plan</button>
    </form>
<%
}
%>

        </div>

        <!-- PREMIUM -->
        <div class="plan-card premium">
            <h3>Premium</h3>
            <div class="price">₹1499/month</div>

            <ul class="features">
                <li>✔ Personal Trainer</li>
                <li>✔ AI Workout Plan</li>
                <li>✔ 24/7 Support</li>
            </ul>

           <%
if("Premium".equals(activePlan)){
%>
    <button class="btn btn-red" disabled>Active Plan ✅</button>
<%
}else{
%>
    <form action="<%= request.getContextPath() %>/createOrder" method="POST">
        <input type="hidden" name="plan" value="Premium">
        <input type="hidden" name="amount" value="1499">
        <button class="btn btn-red">Choose Plan</button>
    </form>
<%
}
%>

        </div>

    </div>

</div>

 <script>
function togglePopup() {
    const popup = document.getElementById('profilePopup');
    const isVisible = popup.style.display === 'block';
    popup.style.display = isVisible ? 'none' : 'block';
}

window.onclick = function(event) {
    if (!event.target.closest('.profile-section')) {
        document.getElementById('profilePopup').style.display = 'none';
    }
}
</script>

</body>
</html>
