<%-- 
    Document   : dashboard
    Created on : 27-Mar-2026, 11:19:18?am
    Author     : DSK
--%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<h2>City Transfer Requests</h2>
<!-- DASHBOARD CARDS -->
<div class="cards">
    <div class="card blue">
        <h3>Total Users</h3>
        <h2>${totalUsers}</h2>
    </div>

<div class="card green">
    <h3>Active Members</h3>
    <h2>${activeMemberships}</h2>
</div>

<div class="card orange">
    <h3>Monthly Plans</h3>
    <h2>${monthly}</h2>
</div>
</div>

<h3>Total Requests: ${requests.size()}</h3>

<table>
    <tr>
        <th>User</th>
        <th>From</th>
        <th>To</th>
        <th>Date</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

<c:forEach var="r" items="${requests}">
    <tr>
        <td>${r.username}</td>
        <td>${r.fromCityName}</td>
        <td>${r.toCityName}</td>
        <td>${r.requestDate}</td>

        <td>
            <span class="status ${r.status.toLowerCase()}">
                ${r.status}
            </span>
        </td>

        <td>
            <c:if test="${r.status == 'PENDING'}">

                <!-- APPROVE -->
                <form action="${pageContext.request.contextPath}/admin/dashboard" 
                      method="post" style="display:inline;">
                    <input type="hidden" name="id" value="${r.transferId}">
                    <button name="action" value="approve" class="btn approve">
                        Approve
                    </button>
                </form>

                <!-- REJECT -->
                <form action="${pageContext.request.contextPath}/admin/dashboard" 
                      method="post" style="display:inline;">
                    <input type="hidden" name="id" value="${r.transferId}">
                    <button name="action" value="reject" class="btn reject">
                        Reject
                    </button>
                </form>

            </c:if>

            <c:if test="${r.status != 'PENDING'}">
                -
            </c:if>
        </td>
    </tr>
</c:forEach>
</table>