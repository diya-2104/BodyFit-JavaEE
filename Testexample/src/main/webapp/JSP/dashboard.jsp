<%-- 
    Document   : dashboard
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.WorkoutProgram" %>
<%@ page import="model.User" %>

<%
   User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String name = user.getName();
    String email = user.getEmail();

   List<WorkoutProgram> programs = (List<WorkoutProgram>) request.getAttribute("programs");
    Integer totalPrograms = (Integer) request.getAttribute("totalPrograms");
    Integer beginner = (Integer) request.getAttribute("beginner");
    Integer intermediate = (Integer) request.getAttribute("intermediate");
    Integer totalWeeks = (Integer) request.getAttribute("totalWeeks");
    
   int displayTotal = (totalPrograms != null) ? totalPrograms : 0;
    int displayBeginner = (beginner != null) ? beginner : 0;
    int displayIntermediate = (intermediate != null) ? intermediate : 0;
    int displayWeeks = (totalWeeks != null) ? totalWeeks : 0;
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

/* Main */
.main {
    margin-left: 260px;
    padding: 30px;
    width: 100%;
}

/* Cards */
.grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 10px;
    display: flex;
    gap: 15px;
    align-items: center;
}

.icon {
    font-size: 22px;
    padding: 15px;
    border-radius: 10px;
}

.blue { background: #dbeafe; color: #2563eb; }
.green { background: #d1fae5; color: #059669; }
.orange { background: #fef3c7; color: #d97706; }
.red { background: #fee2e2; color: #dc2626; }

/* Table */
table {
    width: 100%;
    margin-top: 20px;
    background: white;
    border-radius: 10px;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}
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
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-item active"><i class="fas fa-th-large"></i>Dashboard</a>
    <a href="${pageContext.request.contextPath}/workouts" class="nav-item"><i class="fas fa-dumbbell"></i>Workouts</a>
    <a href="${pageContext.request.contextPath}/profile" class="nav-item"><i class="fas fa-user"></i>Profile</a>
    <a href="${pageContext.request.contextPath}/review" class="nav-item"><i class="fas fa-cog"></i>Review</a>
     <a href="<%= request.getContextPath() %>/JSP/membership.jsp" class="nav-item">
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

    <h1>Dashboard</h1>
    <p>Overview of your workouts</p>

    <!-- CARDS -->
    <div class="grid">

        <div class="card">
            <div class="icon blue"><i class="fas fa-dumbbell"></i></div>
            <div>
                <p>Total Programs</p>
                <h2><%= displayTotal %></h2>
            </div>
        </div>

        <div class="card">
            <div class="icon green"><i class="fas fa-bullseye"></i></div>
            <div>
                <p>Beginner</p>
                <h2><%= displayBeginner %></h2>
            </div>
        </div>

        <div class="card">
            <div class="icon orange"><i class="fas fa-chart-line"></i></div>
            <div>
                <p>Intermediate</p>
                <h2><%= displayIntermediate %></h2>
            </div>
        </div>

        <div class="card">
            <div class="icon red"><i class="fas fa-clock"></i></div>
            <div>
                <p>Total Weeks</p>
                <h2><%= displayWeeks %></h2>
            </div>
        </div>

    </div>

    <!-- RECENT PROGRAMS -->
    <h3>Recent Programs</h3>

    <table>
        <tr>
            <th>Name</th>
            <th>Difficulty</th>
            <th>Weeks</th>
        </tr>

        <%
            if (programs != null && !programs.isEmpty()) {
                for (WorkoutProgram p : programs) {
        %>

        <tr>
            <td><%= p.getProgram_name() %></td>
            <td><%= p.getDifficulty() %></td>
            <td><%= p.getDuration_weeks() %></td>
        </tr>

        <%
                }
            } else {
        %>
        <tr>
            <td colspan="3">No Data</td>
        </tr>
        <% } %>

    </table>
        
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
