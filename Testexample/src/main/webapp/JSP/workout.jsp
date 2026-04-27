<%-- 
    Document   : workout
    Created on : Mar 9, 2026
    Author     : Kp computer
--%>
<%@page import="model.User"%>
<%@page import="javax.naming.InitialContext"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="model.WorkoutProgram"%>
<%@page import="ejb.WorkoutBean"%>

<%
       User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = user.getName();
    String email = user.getEmail();

    // Messages
    String success = request.getParameter("success");
    String error = request.getParameter("error");

    List<WorkoutProgram> list = (List<WorkoutProgram>) request.getAttribute("programs");


%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FitTrack Dashboard</title>
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        /* =========================================
           1. BASE STYLES
           ========================================= */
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


        /* =========================================
           3. MAIN CONTENT AREA
           ========================================= */
        .main {
            flex: 1;
            padding: 40px;
            max-width: 1200px;
            margin-left: 260px; 
        }

        .top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }

        .header-box { display: flex; align-items: center; gap: 16px; }

        .header-icon {
            background: var(--sidebar-bg);
            color: var(--white);
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .header-text h2 { margin: 0; font-size: 24px; font-weight: 700; }
        .header-text p { margin: 4px 0 0; color: var(--text-muted); font-size: 14px; }

        .add-btn {
            background: var(--sidebar-bg);
            color: var(--white);
            padding: 10px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: 0.2s;
            height: fit-content;
            cursor: pointer;
            border: none;
        }

        .add-btn:hover { background: #333; transform: translateY(-1px); }

        /* =========================================
           4. DATA TABLE
           ========================================= */
        .card {
            background: var(--white);
            border-radius: 16px;
            border: 1px solid #e5e7eb;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
            overflow: hidden;
        }

        .table { width: 100%; border-collapse: collapse; }
        .table th {
            text-align: left;
            color: var(--text-muted);
            padding: 18px 24px;
            font-size: 13px;
            font-weight: 600;
            text-transform: uppercase;
            background: #fafafa;
            border-bottom: 1px solid #f3f4f6;
        }

        .table td {
            padding: 20px 24px;
            border-bottom: 1px solid #f3f4f6;
            font-size: 15px;
        }

        .table tr:last-child td { border-bottom: none; }

        .badge {
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .beginner { background: #ecfdf5; color: #10b981; }
        .intermediate { background: #fffbeb; color: #f59e0b; }
        .advanced { background: #fef2f2; color: #ef4444; }

        .actions { color: var(--text-muted); font-size: 16px; }
        .actions i { cursor: pointer; transition: 0.2s; margin-right: 12px; }
        .actions i:hover { color: var(--sidebar-bg); }

        /* =========================================
           5. NEW MODAL (POPUP) STYLES
           ========================================= */
        .modal-overlay {
            position: fixed;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: none; /* Hidden by default */
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }

        .modal-content {
            background: var(--white);
            width: 450px;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1);
            position: relative;
        }

        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }

        .modal-header h3 { margin: 0; font-size: 20px; font-weight: 700; }
        .close-modal { cursor: pointer; color: var(--text-muted); font-size: 18px; }

        .form-group { margin-bottom: 20px; }
        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--text-main);
        }

        .form-group input, .form-group select {
            width: 100%;
            padding: 12px 16px;
            border-radius: 10px;
            border: 1px solid #e5e7eb;
            font-size: 14px;
            box-sizing: border-box;
            outline: none;
            transition: 0.2s;
        }

        .form-group input:focus { border-color: var(--primary-blue); }

        .modal-footer {
            display: flex;
            gap: 12px;
            margin-top: 32px;
        }

        .btn-cancel {
            flex: 1;
            padding: 12px;
            border-radius: 10px;
            border: 1px solid #e5e7eb;
            background: var(--white);
            font-weight: 600;
            cursor: pointer;
        }

        .btn-submit {
            flex: 1;
            padding: 12px;
            border-radius: 10px;
            border: none;
            background: var(--sidebar-bg);
            color: var(--white);
            font-weight: 600;
            cursor: pointer;
        }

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
    <a href="${pageContext.request.contextPath}/workouts" class="nav-item active"><i class="fas fa-dumbbell"></i>Workouts</a>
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

    <main class="main">
        <header class="top">
            <div class="header-box">
                <div class="header-icon"><i class="fas fa-dumbbell"></i></div>
                <div class="header-text">
                    <h2>Workout Programs</h2>
                    <p>Track and manage your fitness routines</p>
                </div>
            </div>
            <button class="add-btn" onclick="openModal()">
                <i class="fas fa-plus"></i> Add Program
            </button>
        </header>

        <section class="card">
            <table class="table">
                <thead>
                    <tr>
                        <th>Program Name</th>
                        <th>Difficulty</th>
                        <th>Duration</th>
                        <th>Actions</th>
                    </tr>
                </thead>
               <tbody>
                <%
                    if(list != null && !list.isEmpty()){
                        for(WorkoutProgram p : list){
                %>

                    <tr>
                        <td><b><%= p.getProgram_name() %></b></td>

                        <td>
                            <span class="badge 
                                <%= p.getDifficulty().equals("Beginner") ? "beginner" :
                                    p.getDifficulty().equals("Intermediate") ? "intermediate" :
                                    "advanced" %>">
                                <%= p.getDifficulty() %>
                            </span>
                        </td>

                        <td style="color: var(--text-muted);">
                            <%= p.getDuration_weeks() %> weeks
                        </td>

                        <td>
                            <button onclick="openEditModal('<%= p.getProgram_id() %>','<%= p.getProgram_name() %>','<%= p.getDifficulty() %>','<%= p.getDuration_weeks() %>')" 
style="border:none; background:none; cursor:pointer;">
    <i class="fas fa-pen"></i>
</button>
                            <form action="workouts" method="post" style="display:inline;">
    <input type="hidden" name="action" value="delete">
    <input type="hidden" name="id" value="<%= p.getProgram_id() %>">
    <button type="submit" style="border:none; background:none; cursor:pointer;">
        <i class="fas fa-trash"></i>
    </button>
</form>
                        </td>
                    </tr>

                <%
                        }
                    } else {
                %>

                    <tr>
                        <td colspan="4" style="text-align:center;">No Data Found</td>
                    </tr>

                <%
                    }
                %>
                </tbody>
            </table>
        </section>
    </main>
</div>

<div class="modal-overlay" id="addProgramModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Add Program</h3>
            <i class="fas fa-times close-modal" onclick="closeModal()"></i>
        </div>
        
        <form id="workoutForm" action="workouts" method="POST">
            <div class="form-group">
                <label>Program Name</label>
                <input type="text" name="programName" placeholder="e.g., Starting Strength" required>
            </div>
            
            <div class="form-group">
                <label>Difficulty</label>
                <select name="difficulty">
                    <option value="Beginner">Beginner</option>
                    <option value="Intermediate">Intermediate</option>
                    <option value="Advanced">Advanced</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Duration (weeks)</label>
                <input type="text" name="duration" placeholder="e.g., 12" required>
            </div>
            
            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeModal()">Cancel</button>
                <button type="submit" class="btn-submit">Add Program</button>
            </div>
        </form>
    </div>
</div>

<div class="modal-overlay" id="editProgramModal">
    <div class="modal-content">
        <div class="modal-header">
            <h3>Edit Program</h3>
            <i class="fas fa-times close-modal" onclick="closeEditModal()"></i>
        </div>

        <form action="workouts" method="POST">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" id="edit-id">

            <div class="form-group">
                <label>Program Name</label>
                <input type="text" name="programName" id="edit-name" required>
            </div>

            <div class="form-group">
                <label>Difficulty</label>
                <select name="difficulty" id="edit-difficulty">
                    <option value="Beginner">Beginner</option>
                    <option value="Intermediate">Intermediate</option>
                    <option value="Advanced">Advanced</option>
                </select>
            </div>

            <div class="form-group">
                <label>Duration (weeks)</label>
                <input type="text" name="duration" id="edit-duration" required>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-cancel" onclick="closeEditModal()">Cancel</button>
                <button type="submit" class="btn-submit">Update</button>
            </div>
        </form>
    </div>
</div>

 <script>
// EXISTING CODE (keep it as it is)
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


// ✅ ADD THIS NEW CODE BELOW

// OPEN ADD MODAL
function openModal() {
    document.getElementById("addProgramModal").style.display = "flex";
}

// CLOSE ADD MODAL
function closeModal() {
    document.getElementById("addProgramModal").style.display = "none";
}

// OPEN EDIT MODAL
function openEditModal(id, name, difficulty, duration) {
    document.getElementById("edit-id").value = id;
    document.getElementById("edit-name").value = name;
    document.getElementById("edit-difficulty").value = difficulty;
    document.getElementById("edit-duration").value = duration;

    document.getElementById("editProgramModal").style.display = "flex";
}

// CLOSE EDIT MODAL
function closeEditModal() {
    document.getElementById("editProgramModal").style.display = "none";
}
</script>

</body>
</html>