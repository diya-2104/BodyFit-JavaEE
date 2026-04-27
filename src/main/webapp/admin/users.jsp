<%-- 
    Document   : users
    Created on : 31-Mar-2026, 7:31:03?pm
    Author     : DSK
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h2>User Management</h2>
<!-- ? STATS CARDS -->
<div class="cards">
    <div class="card blue">
        <h3>Total Users</h3>
        <h2>${totalUsers}</h2>
    </div>
<div class="card green">
    <h3>Active Users</h3>
    <h2>${activeUsers}</h2>
</div>

<div class="card orange">
    <h3>Monthly Plans</h3>
    <h2>${planStats['monthly']}</h2>
</div>
</div>
<!-- ? FILTER SECTION -->

<div class="filter-bar">
<input type="text" id="searchInput" placeholder="Search by name...">

<select id="planFilter">
    <option value="">All Plans</option>
    <option value="monthly">Monthly</option>
    <option value="quarterly">Quarterly</option>
    <option value="yearly">Yearly</option>
</select>
</div>
<!-- ? USERS TABLE -->
<table id="usersTable">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>City</th>
    </tr>

<c:forEach var="u" items="${users}">
    <tr>
        <td>${u.id}</td>
        <td class="name">${u.username}</td>
        <td>${u.email}</td>
        <td>${u.city}</td>
    </tr>
</c:forEach>
</table>
<!-- ? SIMPLE FILTER SCRIPT -->
<script>
const searchInput = document.getElementById("searchInput");
const table = document.getElementById("usersTable");

searchInput.addEventListener("keyup", function () {
    let filter = searchInput.value.toLowerCase();
    let rows = table.getElementsByTagName("tr");

    for (let i = 1; i < rows.length; i++) {
        let name = rows[i].getElementsByClassName("name")[0];
        if (name) {
            let text = name.textContent.toLowerCase();
            rows[i].style.display = text.includes(filter) ? "" : "none";
        }
    }
});
</script>

