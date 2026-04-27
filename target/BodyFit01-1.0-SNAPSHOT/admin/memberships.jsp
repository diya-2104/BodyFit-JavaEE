<%--
    Document   : memberships
    Created on : 24-Apr-2026, 8:29:01?am
    Author     : DSK
--%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Membership Requests</h2>

<table>
    <tr>
        <th>User</th>
        <th>Plan</th>
        <th>Date</th>
        <th>Status</th>
        <th>Action</th>
    </tr>

    <c:forEach var="m" items="${membershipRequests}">
        <tr>
            <td>${m.username}</td>
            <td>${m.planType}</td>
            <td>${m.requestDate}</td>
            <td>${m.status}</td>

            <td>
                <c:if test="${m.status == 'PENDING'}">
                    <form method="post">
                        <input type="hidden" name="id" value="${m.requestId}">
                        <button name="action" value="approve">Approve</button>
                        <button name="action" value="reject">Reject</button>
                    </form>
                </c:if>
            </td>
        </tr>
    </c:forEach>
</table>