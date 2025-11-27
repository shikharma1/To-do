<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.library.DBConnection" %>

<%
    // Ensure Navbar/Auth is included
    if (session.getAttribute("admin") == null) { response.sendRedirect("login.jsp"); return; }
    Connection conn = DBConnection.getConnection();
    String action = request.getParameter("action");
    String msg = "";

    // LOGIC: Complete
    if ("complete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement pst = conn.prepareStatement("UPDATE tasks SET status='completed' WHERE id=?");
        pst.setInt(1, id);
        pst.executeUpdate();
        msg = "Task marked as completed.";
    }

    // LOGIC: Delete
    if ("delete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement pst = conn.prepareStatement("DELETE FROM tasks WHERE id=?");
        pst.setInt(1, id);
        pst.executeUpdate();
        msg = "Task deleted.";
    }

    PreparedStatement ps = conn.prepareStatement("SELECT * FROM tasks WHERE status='pending' ORDER BY id DESC");
    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Pending Tasks</title>
    <style>
        /* Sub-Navigation Tabs */
        .tab-nav { display: flex; gap: 20px; border-bottom: 1px solid var(--border); margin-bottom: 25px; }
        .tab-link { padding: 10px 5px; text-decoration: none; color: var(--text-light); font-weight: 500; font-size: 0.95rem; border-bottom: 2px solid transparent; transition: all 0.2s; }
        .tab-link:hover { color: var(--brand-dark); }
        .tab-link.active { color: var(--brand-primary); border-bottom-color: var(--brand-primary); }

        /* Action Buttons */
        .btn-action { margin-right: 10px; text-decoration: none; font-size: 0.85rem; font-weight: 500; }
        .act-complete { color: var(--success); }
        .act-edit { color: #3182ce; } /* Professional Blue */
        .act-del { color: var(--danger); }

        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid var(--border); }
        th { background: #f8fafc; color: var(--text-light); font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.5px; }
    </style>
</head>
<body>

    <%@ include file="navbar.jsp" %>

    <div class="container">

        <h1 class="page-title">Task Management</h1>

        <div class="tab-nav">
            <a href="index.jsp" class="tab-link">All Tasks</a>
            <a href="pending.jsp" class="tab-link active">Pending</a>
            <a href="completed.jsp" class="tab-link">Completed</a>
        </div>

        <% if (!msg.isEmpty()) { %>
            <div style="background:var(--bg-body); color:var(--brand-dark); border:1px solid var(--brand-primary); padding:12px; border-radius:6px; margin-bottom:20px;">
                <%= msg %>
            </div>
        <% } %>

        <div class="card" style="background: var(--surface); border: 1px solid var(--border); border-radius: 8px; padding: 0;">
            <table>
                <tr>
                    <th width="10%">ID</th>
                    <th width="50%">Description</th>
                    <th width="40%">Actions</th>
                </tr>

                <%
                    boolean empty = true;
                    while (rs.next()) { empty = false;
                %>
                <tr>
                    <td style="color: var(--text-light);">#<%= rs.getInt("id") %></td>
                    <td style="font-weight: 500; color: var(--brand-dark);"><%= rs.getString("title") %></td>
                    <td>
                        <a class="btn-action act-complete" href="pending.jsp?action=complete&id=<%= rs.getInt("id") %>">Complete</a>
                        <a class="btn-action act-edit" href="edit.jsp?id=<%= rs.getInt("id") %>">Edit</a>
                        <a class="btn-action act-del" href="pending.jsp?action=delete&id=<%= rs.getInt("id") %>" onclick="return confirm('Remove task?')">Delete</a>
                    </td>
                </tr>
                <% } %>

                <% if (empty) { %>
                    <tr><td colspan="3" style="text-align: center; padding: 30px; color: var(--text-light);">No pending tasks found.</td></tr>
                <% } %>
            </table>
        </div>
    </div>

</body>
</html>