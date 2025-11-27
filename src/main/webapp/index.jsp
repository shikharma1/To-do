<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.sql.*, com.library.DBConnection" %>

<%
    // LOGIN CHECK
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Connection conn = DBConnection.getConnection();
    String action = request.getParameter("action");
    String message = null;
    String messageType = null;

    if ("add".equals(action)) {
        String title = request.getParameter("title");
        if (title != null && !title.trim().isEmpty()) {
            PreparedStatement ps = conn.prepareStatement("INSERT INTO tasks (title, status) VALUES (?, 'pending')");
            ps.setString(1, title.trim());
            ps.executeUpdate();
            message = "New task successfully created.";
            messageType = "success";
        }
    }

    if ("complete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement ps = conn.prepareStatement("UPDATE tasks SET status='completed' WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
        message = "Task marked as completed.";
        messageType = "success";
    }

    if ("delete".equals(action)) {
        int id = Integer.parseInt(request.getParameter("id"));
        PreparedStatement ps = conn.prepareStatement("DELETE FROM tasks WHERE id=?");
        ps.setInt(1, id);
        ps.executeUpdate();
        message = "Task record removed.";
        messageType = "success";
    }

    PreparedStatement ps = conn.prepareStatement("SELECT * FROM tasks ORDER BY id DESC");
    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Task Dashboard</title>

    <style>
        :root {
            --brand-dark: #3e3b36;
            --brand-primary: #8d6e63;
            --bg-body: #f7f9fc;
            --surface: #ffffff;
            --border: #e2e8f0;
            --text-dark: #2d3748;
            --text-light: #718096;
            --success-bg: #def7ec;
            --success-text: #03543f;
            --pending-bg: #fff3cd;
            --pending-text: #856404;
            --danger: #e53e3e;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-body);
            margin: 0;
        }

        /* Navbar Section */
        .navbar {
            background-color: var(--brand-dark);
            padding: 0 40px;
            height: 64px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .nav-left {
            display: flex;
            align-items: center;
            gap: 30px;
        }

        .nav-left h2 {
            color: white;
            margin: 0;
            font-size: 1.1rem;
        }

        .menu a {
            color: #dcdcdc;
            text-decoration: none;
            margin-right: 20px;
            font-size: 0.9rem;
            transition: 0.2s;
        }

        .menu a:hover {
            color: #ffffff;
        }

        .logout-btn {
            color: #fff;
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 4px;
            border: 1px solid rgba(255,255,255,0.4);
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card {
            background: var(--surface);
            padding: 25px;
            border-radius: 8px;
            border: 1px solid var(--border);
            margin-bottom: 25px;
        }

        .add-form {
            display: flex;
            gap: 15px;
        }

        .add-form input {
            padding: 10px;
            flex: 1;
        }

        .add-form button {
            background: var(--brand-primary);
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 6px;
        }

        .table-container {
            overflow-x: auto;
            border: 1px solid var(--border);
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #f8fafc;
            padding: 14px;
            font-size: 12px;
            text-transform: uppercase;
            color: var(--text-light);
        }

        td {
            padding: 14px;
            border-bottom: 1px solid var(--border);
        }

        .badge-pending { background: var(--pending-bg); color: var(--pending-text); padding: 4px 10px; border-radius: 20px; }
        .badge-completed { background: var(--success-bg); color: var(--success-text); padding: 4px 10px; border-radius: 20px; }

        .action-btn { font-size: 0.85rem; text-decoration: none; margin-right: 10px; }
        .btn-complete { color: green; }
        .btn-delete { color: var(--danger); }

        .empty-state { text-align: center; padding: 30px; color: var(--text-light); }

    </style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="nav-left">
        <h2>Admin Dashboard</h2>

        <div class="menu">
            <a href="index.jsp">Dashboard</a>
            <a href="pending.jsp">Pending Tasks</a>
            <a href="completed.jsp">Completed Tasks</a>
            <a href="index.jsp#add-section">Add Task</a>
            <a href="edit.jsp">Edit Task</a>
        </div>
    </div>

    <a href="logout.jsp" class="logout-btn">Logout</a>
</div>

<div class="container">
    <div class="header-section">
        <h1>Task Management</h1>
    </div>

    <% if (message != null) { %>
        <div class="alert success"><%= message %></div>
    <% } %>

    <!-- Add Task Form -->
    <div class="card" id="add-section">
        <form action="index.jsp" method="post" class="add-form">
            <input type="hidden" name="action" value="add">
            <input type="text" name="title" placeholder="Enter task..." required>
            <button type="submit">Add Task</button>
        </form>
    </div>

    <!-- Task Table -->
    <div class="table-container">
        <table>
            <tr>
                <th>ID</th>
                <th>Description</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>

            <%
                boolean hasData = false;
                while (rs.next()) { hasData = true;
            %>
                <tr>
                    <td>#<%= rs.getInt("id") %></td>
                    <td><%= rs.getString("title") %></td>
                    <td>
                        <span class="badge-<%= rs.getString("status") %>">
                            <%= rs.getString("status") %>
                        </span>
                    </td>
                    <td>
                        <% if ("pending".equals(rs.getString("status"))) { %>
                            <a href="index.jsp?action=complete&id=<%= rs.getInt("id") %>" class="action-btn btn-complete">Complete</a>
                        <% } %>
                        <a href="index.jsp?action=delete&id=<%= rs.getInt("id") %>" class="action-btn btn-delete"
                            onclick="return confirm('Delete this task?')">Delete</a>
                    </td>
                </tr>
            <% } %>

            <% if (!hasData) { %>
            <tr><td colspan="4" class="empty-state">No tasks found.</td></tr>
            <% } %>
        </table>
    </div>
</div>

</body>
</html>
