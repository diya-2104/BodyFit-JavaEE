<%--
Document   : index
Created on : Mar 9, 2026, 9:49:35 AM
Author     : Kp computer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String currentPage = request.getRequestURI();
%>
<!DOCTYPE html>

<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Body Fitness</title>

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>

body{
font-family:Arial;
margin:0;
background:#f4f4f4;
animation: pageLoad 1s ease;
}

header{
background:#111;
color:white;
padding:8px;
display:flex;
justify-content:space-between;
align-items:center;
}

header a{
    color:white;
    text-decoration:none;
    margin-left:20px;
    font-weight:bold;
    transition:0.3s;
}

header a:not(.active):hover{
    color:#60A5FA;
}

header a.active{
    color:#3B82F6;
    border-bottom:2px solid #3B82F6;
}

.hero{
height:80vh;
background:url("https://images.unsplash.com/photo-1558611848-73f7eb4001a1");
background-size:cover;
background-position:center;
display:flex;
align-items:center;
justify-content:center;
color:white;
text-align:center;
}

.hero h1{
font-size:50px;
animation: fadeInDown 1s ease;
}

.hero p{
animation: fadeInUp 1s ease;
}

.btn{
background:#3B82F6;
padding:12px 25px;
color:white;
text-decoration:none;
border-radius:5px;
transition: 0.3s;
}

.btn:hover{
background:#2563EB;
transform: scale(1.05);
}

.section{
padding:90px 50px;
background:#0B0F19;
color:white;
min-height:750px;
}

.form-group{
display:flex;
flex-direction:column;
gap:6px;
margin-bottom:18px;
}

.form-row{
display:flex;
gap:20px;
margin-bottom:18px;
}

.form-row .form-group{
flex:1;
margin-bottom:0;
}

label{
font-size:14px;
color:#D1D5DB;
}

input, select, textarea{
width:100%;
padding:12px;
border-radius:8px;
border:none;
background:#1F2937;
color:white;
}

textarea{
min-height:100px;
resize:none;
}

button{
width:100%;
padding:14px;
border:none;
border-radius:10px;
background:#374151;
color:white;
cursor:pointer;
transition:0.3s;
}

button:hover{
background:#4B5563;
}

.card{
background:#111827;
padding:25px;
border-radius:15px;
min-height:650px;
}

footer{
background:#111;
color:white;
text-align:center;
padding:15px;
}

@keyframes fadeInDown{
from{opacity:0; transform:translateY(-40px);}
to{opacity:1; transform:translateY(0);}
}

@keyframes fadeInUp{
from{opacity:0; transform:translateY(40px);}
to{opacity:1; transform:translateY(0);}
}

@keyframes pageLoad{
from{opacity:0;}
to{opacity:1;}
}

/* RESULT UI STYLES */

.workout-container{
    background:#F9FAFB !important;
    color:#111 !important;
    border-radius:12px;
    padding:20px;
    font-family:Arial;
    text-align: left;
    width: 100%;
    box-sizing: border-box;
}

.workout-header h2{
    margin:0;
    font-size:26px;
    font-weight:bold;
    color: #111 !important;
}

.workout-info{
    display:flex;
    justify-content:space-between;
    background:#E5E7EB;
    padding:15px;
    border-radius:10px;
    margin-top: 20px;
    margin-bottom:25px;
}

.workout-info label{
    font-size:12px;
    color:#6B7280 !important;
}

.workout-info p{
    margin:5px 0 0;
    font-weight:bold;
    color: #111 !important;
}

.exercise-title{
    margin-bottom:15px;
    font-size:22px;
    color: #111 !important;
}

.exercise-box{
    border:2px solid #E5E7EB;
    border-radius:12px;
    padding:15px;
    margin-bottom:15px;
    background:white;
    color: #111 !important;
}

.exercise-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
}

.exercise-header h4{
    margin:0;
    color: #111 !important;
}

.exercise-header span{
    color:#7C3AED;
    font-weight:bold;
}

.exercise-box p{
    color:#4B5563 !important;
    margin-top:10px;
}

</style>
</head>

<body>

<header>
<div style="display:flex; align-items:center; justify-content:space-between; width:100%;">
<div style="display:flex; align-items:center; gap:10px;">
<img src="../images/logo1.jpg" width="50">
<h2>Body Fitness</h2>
</div>
<nav>
<a href="index.jsp" class="<%= currentPage.contains("index.jsp") ? "active" : "" %>">Home</a>
<a href="login.jsp" class="<%= currentPage.contains("login.jsp") ? "active" : "" %>">Login</a>
<a href="register.jsp" class="<%= currentPage.contains("register.jsp") ? "active" : "" %>">Register</a>
</nav>
</div>
</header>

<div class="hero">
<div>
<h1>Transform Your Body</h1>
<p>Join Body Fitness Today</p>
<br>
<a href="register.jsp" class="btn">
<i class="fas fa-user-plus"></i> Start Free Trial
</a>
</div>
</div>

<div class="section">
<h2 style="text-align:center; margin-bottom:40px;">✨ AI Workout Builder</h2>

<div style="display:flex; gap:30px; flex-wrap:wrap; justify-content:center; align-items:stretch;">

<div class="card" style="flex:1; min-width:320px; max-width:500px; overflow:auto;">
    <div style="display:flex; gap:10px; margin-bottom:25px;">
        <button style="flex:1; background:#1F2937;">🔴 Guided Mode</button>
        <button style="flex:1; background:#111; color:gray;">⚪ Chat Mode</button>
    </div>
    <div class="form-group"><label>Client Name *</label><input type="text" id="name" placeholder="Enter client name"></div>
    <div class="form-row">
        <div class="form-group"><label>Goal *</label><select id="goal"><option value="">Select Goal</option><option value="fat loss">Fat Loss</option><option value="muscle gain">Muscle Gain</option></select></div>
        <div class="form-group"><label>Location *</label><select id="location"><option value="">Select Location</option><option value="home">Home</option><option value="gym">Gym</option></select></div>
    </div>
    <div class="form-row">
        <div class="form-group"><label>Intensity *</label><select id="intensity"><option value="">Select Intensity</option><option value="low">Low</option><option value="medium">Medium</option><option value="high">High</option></select></div>
        <div class="form-group"><label>Type *</label><select id="type"><option value="">Select Strength</option><option value="strength">Strength</option><option value="cardio">Cardio</option></select></div>
    </div>
    <div class="form-row">
        <div class="form-group"><label>Duration *</label><select id="duration"><option value="">Select Duration</option><option value="30">30 min</option><option value="60">60 min</option></select></div>
        <div class="form-group"><label>Age *</label><select id="age"><option value="">Select Age</option><option value="15-30">15-30</option><option value="35-50">35-50</option></select></div>
    </div>
    <div class="form-row">
        <div class="form-group"><label>Target Areas *</label><select id="areas"><option value="">Select Areas</option><option value="full body">Full Body</option><option value="upper body">Upper Body</option></select></div>
        <div class="form-group"><label>Injuries</label><select id="injuries"><option value="">Select Injuries</option><option value="none">None</option><option value="knee">Knee</option></select></div>
    </div>
    <div class="form-group"><label>Notes (optional)</label><textarea id="notes"></textarea></div>
    <button onclick="generateWorkout(event)">✨ Generate Workout with AI</button>
</div>

<div class="card" id="right-panel-outer" style="flex:1; min-width:320px; max-width:500px; display:flex; flex-direction:column; justify-content:center; text-align:center; overflow: auto;">
    
    <div id="status-box">
        <h2 style="color:#A78BFA;" id="status-title">AI Workout Assistant</h2>
        <p style="color:#9CA3AF;" id="status-text">Fill form and click generate</p>
    </div>

    <div id="workout-ui" class="workout-container" style="display:none;">
        <div class="workout-header"><h2 id="out-title"></h2></div>
        <div class="workout-info">
            <div><label>Goal</label><p id="out-goal"></p></div>
            <div><label>Intensity</label><p id="out-intensity"></p></div>
            <div><label>Duration</label><p id="out-duration"></p></div>
        </div>
        <h3 class="exercise-title">Exercises (<span id="out-count">0</span>)</h3>
        <div id="exercise-list"></div>
    </div>

</div>
</div>
</div>

<footer><p>© 2026 Body Fitness | Train Hard • Stay Strong • Live Healthy</p></footer>

<script>
async function generateWorkout(e) {
    if (e) e.preventDefault();

    const statusTitle = document.getElementById("status-title");
    const statusText = document.getElementById("status-text");
    const workoutUI = document.getElementById("workout-ui");
    const statusBox = document.getElementById("status-box");
    const rightPanel = document.getElementById("right-panel-outer");
    const listDiv = document.getElementById("exercise-list");

    // 1. Reset UI State
    workoutUI.style.display = "none";
    statusBox.style.display = "block";
    statusTitle.innerText = "⏳ Building Your Plan...";
    listDiv.innerHTML = ""; 

    const formData = {
        name: document.getElementById("name").value,
        goal: document.getElementById("goal").value,
        location: document.getElementById("location").value,
        intensity: document.getElementById("intensity").value,
        type: document.getElementById("type").value,
        duration: document.getElementById("duration").value,
        age: document.getElementById("age").value,
        areas: document.getElementById("areas").value,
        injuries: document.getElementById("injuries").value,
        notes: document.getElementById("notes").value
    };

    try {
        const res = await fetch("https://iljcewacrhcfxunnsial.supabase.co/functions/v1/generate-workout", {
            method: "POST",
            headers: {
                "Content-Type": "application/json",
                "apikey": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlsamNld2FjcmhjZnh1bm5zaWFsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY3OTM3ODEsImV4cCI6MjA5MjM2OTc4MX0.w0TGGf4SHi6ep_mdQ1mdxOeB6va9HLUxc6iQVRKb-Ec",
                "Authorization": "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlsamNld2FjcmhjZnh1bm5zaWFsIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzY3OTM3ODEsImV4cCI6MjA5MjM2OTc4MX0.w0TGGf4SHi6ep_mdQ1mdxOeB6va9HLUxc6iQVRKb-Ec"
            },
            body: JSON.stringify(formData)
        });

        // ✅ IMPORTANT ERROR HANDLING
        if (!res.ok) {
            const errorText = await res.text();
            console.error("Server Error:", errorText);

            statusTitle.innerText = "❌ Server Error";
            statusText.innerText = errorText;
            return;
        }

        const dataResult = await res.json();
        console.log("Verified API Data:", dataResult);

        // 2. Identify Exercise Array
        let exercises = dataResult.exercises || [];

        // 3. Fill Header
        document.getElementById("out-title").innerText = dataResult.title || "Custom Workout";
        document.getElementById("out-goal").innerText = formData.goal;
        document.getElementById("out-intensity").innerText = formData.intensity;
        document.getElementById("out-duration").innerText = formData.duration + " min";
        document.getElementById("out-count").innerText = exercises.length;

        // 4. Render Exercise Cards
        exercises.forEach((ex, i) => {
            const name = ex.name || ex.exercise || "Unknown Exercise";
            const desc = ex.description || ex.desc || "No description available.";
            const sets = ex.sets || "3";
            const reps = ex.reps || "12";
            const rest = ex.rest || "60s";

            const div = document.createElement("div");
            div.className = "exercise-box";

            div.style.cssText = "background:white; color:#111 !important; padding:15px; border-radius:12px; margin-bottom:15px; border:2px solid #E5E7EB; text-align:left;";
            console.log("Exercise Data:", ex);
           // ... inside your exercises.forEach loop ...
           div.innerHTML = `
    <div style="display:flex; justify-content:space-between; align-items:center;">
        <h4 style="margin:0; color:#111 !important; font-size:18px; font-weight:bold;">
            \${i+1}. \${name}
        </h4>
        <span style="color:#3B82F6; font-weight:bold;">
            \${sets} sets x \${reps}
        </span>
    </div>
    <p style="margin:10px 0; font-size:14px; color:#4B5563 !important; line-height:1.4;">
        \${desc}
    </p>
    <div style="font-size:12px; color:#6B7280; font-weight:bold;">
       <i class="fas fa-redo"></i> Rest: \${rest}
    </div>
`;
            listDiv.appendChild(div);
        });

        // 5. Reveal UI
        statusBox.style.display = "none";
        workoutUI.style.display = "block";
        rightPanel.style.justifyContent = "flex-start";

    } catch (err) {
        console.error("Render Error:", err);
        statusTitle.innerText = "❌ Error Displaying Data";
        statusText.innerText = "Check connection or console for details.";
    }
}
</script>
</body>
</html>