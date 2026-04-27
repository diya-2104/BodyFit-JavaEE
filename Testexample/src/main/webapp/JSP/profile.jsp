<%-- 
    Document   : profile
    Created on : Mar 28, 2026, 9:46:02 AM
    Author     : Kp computer
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User" %>
<%
    // 1. DATA RETRIEVAL: Fetch user object passed from ProfileServlet
    User user = (User) request.getAttribute("user");
    if (user == null) {
        user = (User) session.getAttribute("user");
    }
    
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/JSP/login.jsp");
        return; 
    }
    // 2. NULL SAFETY: Fallback values if database record is incomplete
   String name = (user.getName() != null) ? user.getName() : "Guest";
    String email = (user.getEmail() != null) ? user.getEmail() : "";
    String gender = (user.getGender() != null) ? user.getGender() : "";
    int age = user.getAge();
    double height = user.getHeight();
    double weight = user.getWeight();
    String phone = (user.getPhone() != null) ? user.getPhone() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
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
    font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif;
    margin: 0;
    display: flex;
    height: 100vh;
    background-color: var(--bg-light); /* FIXED */
    color: var(--text-main); /* FIXED */
}

/* --- Sidebar Navigation (UPDATED LIKE WORKOUT PAGE) --- */
.sidebar {
    width: 260px;
    background: var(--sidebar-bg);
    padding: 24px;
    display: flex;
    flex-direction: column;
    color: var(--white);
    position: sticky;
    top: 0;
    height: 100vh;
    box-sizing: border-box;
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

/* --- Responsive Form Grid --- */
.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 24px;
}

.field-group { display: flex; flex-direction: column; }
.full-width { grid-column: span 2; }

label {
    font-size: 14px;
    font-weight: 600;
    margin-bottom: 8px;
    color: #444;
}

.input-style {
    padding: 12px 16px;
    border: 1px solid #ddd;
    border-radius: 8px;
    font-size: 15px;
    outline: none;
    transition: border-color 0.2s;
}

.input-style:focus { border-color: var(--primary-blue); }
.input-style.readonly { background-color: #f9f9f9; color: #888; cursor: not-allowed; }

.hint-text { font-size: 12px; color: #999; margin-top: 6px; }

.submit-bar {
    margin-top: 32px;
    padding-top: 24px;
    border-top: 1px solid #e5e7eb;
}

.btn-primary {
    background: var(--primary-blue);
    color: white;
    border: none;
    padding: 14px 28px;
    border-radius: 10px;
    font-weight: 600;
    cursor: pointer;
    transition: opacity 0.2s;
}

.btn-primary:hover { opacity: 0.9; }

    </style>
</head>
<body>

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
    <a href="${pageContext.request.contextPath}/profile" class="nav-item active"><i class="fas fa-user"></i>Profile</a>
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

    <main class="content-area">
        <header class="page-header">
            <p>Manage your account information and preferences.</p>
        </header>

        <section class="profile-card">
            <h2 class="section-title">Account Information</h2>

            <div class="user-intro">
                <div class="avatar-circle">👤</div>
                <div>
                    <h3 style="margin: 0; font-size: 1.5rem;"><%= name %></h3>
                    <p style="margin: 4px 0; color: var(--text-muted);"><%= email %></p>
                </div>
            </div>

           <form action="${pageContext.request.contextPath}/profile" method="POST">
                <div class="form-grid">
                    
                    <div class="field-group full-width">
                        <label for="name">Display Name</label>
                        <input type="text" id="name" name="name" class="input-style" value="<%= name %>" required>
                    </div>

                    <div class="field-group full-width">
                        <label>Email Address</label>
                        <input type="email" class="input-style readonly" value="<%= email %>" readonly>
                        <span class="hint-text">Email cannot be changed in demo mode.</span>
                    </div>

                    <div class="field-group">
                        <label for="phone">Phone Number</label>
                        <input type="text" id="phone" name="phone" class="input-style" value="<%= phone %>">
                    </div>

                    <div class="field-group">
                        <label for="gender">Gender</label>
                        <select id="gender" name="gender" class="input-style">
                            <option value="">Select Gender</option>
                            <option value="Male" <%= "Male".equalsIgnoreCase(gender) ? "selected" : "" %>>Male</option>
                            <option value="Female" <%= "Female".equalsIgnoreCase(gender) ? "selected" : "" %>>Female</option>
                            <option value="Other" <%= "Other".equalsIgnoreCase(gender) ? "selected" : "" %>>Other</option>
                        </select>
                    </div>

                    <div class="field-group">
                        <label for="age">Age</label>
                        <input type="number" id="age" name="age" class="input-style" value="<%= age %>">
                    </div>

                    <div class="field-group">
                        <label for="height">Height (cm)</label>
                        <input type="number" step="0.1" id="height" name="height" class="input-style" value="<%= height %>">
                    </div>

                    <div class="field-group">
                        <label for="weight">Weight (kg)</label>
                        <input type="number" step="0.1" id="weight" name="weight" class="input-style" value="<%= weight %>">
                    </div>

                    <div class="field-group">
                        <label>Member Since</label>
                        <p style="margin: 10px 0 0 0; color: var(--text-muted);">March 2026</p>
                    </div>

                </div>

                <div class="submit-bar">
                    <button type="submit" class="btn-primary">Save Changes</button>
                </div>
            </form>
        </section>
    </main>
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
