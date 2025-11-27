<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.library.DBConnection" %>

<%
    if (session.getAttribute("admin") == null) { response.sendRedirect("login.jsp"); return; }
    Connection conn = DBConnection.getConnection();
    String action = request.getParameter("action");
    String msg = "";

    // LOGIC: Restore
    if ("restore".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement pst = conn.prepareStatement("UPDATE tasks SET status='pending' WHERE id=?");
        pst.setInt(1, id);
        pst.executeUpdate();
        msg = "Task restored to pending list.";
    }

    // LOGIC: Delete
    if ("delete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement pst = conn.prepareStatement("DELETE FROM tasks WHERE id=?");
        pst.setInt(1, id);
        pst.executeUpdate();
        msg = "Task permanently deleted.";
    }

    PreparedStatement ps = conn.prepareStatement("SELECT * FROM tasks WHERE status='completed' ORDER BY id DESC");
    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Completed Tasks</title>
    <style>
        /* Shared Styles from Pending (Tabs) */
        .tab-nav { display: flex; gap: 20px; border-bottom: 1px solid var(--border); margin-bottom: 25px; }
        .tab-link { padding: 10px 5px; text-decoration: none; color: var(--text-light); font-weight: 500; font-size: 0.95rem; border-bottom: 2px solid transparent; transition: all 0.2s; }
        .tab-link:hover { color: var(--brand-dark); }
        .tab-link.active { color: var(--brand-primary); border-bottom-color: var(--brand-primary); }

        /* Actions */
        .btn-action { margin-right: 15px; text-decoration: none; font-size: 0.85rem; font-weight: 500; }
        .act-restore { color: #3182ce; }
        .act-del { color: var(--text-light); transition: 0.2s; }
        .act-del:hover { color: var(--danger); }

        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid var(--border); }
        th { background: #f8fafc; color: var(--text-light); font-size: 0.75rem; text-transform: uppercase; }
    </style>
</head>
<body>

    <%@ include file="navbar.jsp" %>

    <div class="container">

        <h1 class="page-title">Task Management</h1>

        <div class="tab-nav">
            <a href="index.jsp" class="tab-link">All Tasks</a>
            <a href="pending.jsp" class="tab-link">Pending</a>
            <a href="completed.jsp" class="tab-link active">Completed</a>
        </div>

        <% if (!msg.isEmpty()) { %>
            <div style="background: #f0fff4; color: #22543d; border: 1px solid #c6f6d5; padding: 12px; border-radius: 6px; margin-bottom: 20px;">
                <%= msg %>
            </div>
        <% } %>

        <div class="card" style="background: var(--surface); border: 1px solid var(--border); border-radius: 8px; padding: 0;">
            <table>
                <tr>
                    <th width="10%">ID</th>
                    <th width="50%">Task Description</th>
                    <th width="20%">Date</th> <th width="20%">Actions</th>
                </tr>

                <%
                    boolean empty = true;
                    while (rs.next()) { empty = false;
                %>
                <tr>
                    <td style="color: var(--text-light);">#<%= rs.getInt("id") %></td>
                    <td style="color: #a0aec0; text-decoration: line-through;"><%= rs.getString("title") %></td>
                    <td style="color: var(--text-light); font-size: 0.85rem;">-</td>
                    <td>
                        <a class="btn-action act-restore" href="completed.jsp?action=restore&id=<%= rs.getInt("id") %>">Restore</a>
                        <a class="btn-action act-del" href="completed.jsp?action=delete&id=<%= rs.getInt("id") %>" onclick="return confirm('Delete permanently?')">Delete</a>
                    </td>
                </tr>
                <% } %>

                <% if (empty) { %>
                    <tr><td colspan="4" style="text-align: center; padding: 30px; color: var(--text-light);">No completed tasks found.</td></tr>
                <% } %>
            </table>
        </div>
    </div>

</body>
</html>