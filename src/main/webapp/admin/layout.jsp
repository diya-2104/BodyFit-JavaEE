<%--
    Document   : layout
    Created on : 24-Apr-2026, 8:37:49?am
    Author     : DSK
--%>
<%
    String contentPage = (String) request.getAttribute("page");

    if (contentPage == null) {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <title>Admin Panel</title>
        <link rel="stylesheet" href="<%= request.getContextPath()%>/admin/admin.css">
    </head>

    <body>

        <div class="header">
            Admin Panel - BodyFit
        </div>

        <div class="container">

            <div class="sidebar">
                <a href="<%= request.getContextPath()%>/admin/dashboard">City Transfer Requests</a>
                <a href="<%= request.getContextPath()%>/admin/users">Users</a>
                <a href="<%= request.getContextPath()%>/admin/memberships">Membership Requests</a>
                <a href="<%= request.getContextPath()%>/AdminLogoutServlet">Logout</a>
            </div>

            <div class="content">
                <jsp:include page="<%= contentPage%>" />
            </div>

        </div>
    </body>
</html>