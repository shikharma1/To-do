<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.library.DBConnection" %>

<%
    // 1. AUTH CHECK
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 2. SAFETY CHECK: Ensure ID is present
    String idParam = request.getParameter("id");
    if (idParam == null || idParam.trim().isEmpty()) {
        response.sendRedirect("index.jsp"); // Redirect if no ID provided
        return;
    }

    Connection conn = DBConnection.getConnection();
    int id = Integer.parseInt(idParam); // Now safe to parse

    // 3. UPDATE LOGIC
    if ("update".equals(request.getParameter("action"))) {
        String title = request.getParameter("title");
        String status = request.getParameter("status");

        PreparedStatement pst = conn.prepareStatement("UPDATE tasks SET title=?, status=? WHERE id=?");
        pst.setString(1, title);
        pst.setString(2, status);
        pst.setInt(3, id);
        pst.executeUpdate();

        response.sendRedirect("index.jsp");
        return;
    }

    // 4. FETCH DATA
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM tasks WHERE id=?");
    ps.setInt(1, id);
    ResultSet rs = ps.executeQuery();

    // Safety check: If ID does not exist in DB, go back
    if (!rs.next()) {
        response.sendRedirect("index.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Edit Task</title>
    <style>
        .edit-card {
            background: var(--surface);
            max-width: 600px;
            margin: 0 auto;
            padding: 40px;
            border-radius: 8px;
            border: 1px solid var(--border);
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
        }

        .form-group { margin-bottom: 20px; }

        label {
            display: block;
            margin-bottom: 8px;
            color: var(--text-light);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 600;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 1rem;
            color: var(--text-dark);
            font-family: inherit;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--brand-primary);
            box-shadow: 0 0 0 3px rgba(141, 110, 99, 0.1);
        }

        .btn-save {
            width: 100%;
            padding: 14px;
            background: var(--brand-primary);
            color: white;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: opacity 0.2s;
        }

        .btn-save:hover { opacity: 0.9; }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: var(--text-light);
            text-decoration: none;
            font-size: 0.9rem;
        }
        .back-link:hover { color: var(--brand-dark); }
    </style>
</head>
<body>

    <%@ include file="navbar.jsp" %>

    <div class="container">
        <h1 class="page-title" style="text-align: center; border-bottom: none;">Edit Task #<%= id %></h1>

        <div class="edit-card">
            <form method="post" action="edit.jsp?id=<%= id %>">
                <input type="hidden" name="action" value="update">

                <div class="form-group">
                    <label>Task Description</label>
                    <input type="text" name="title" class="form-control" value="<%= rs.getString("title") %>" required>
                </div>

                <div class="form-group">
                    <label>Current Status</label>
                    <select name="status" class="form-control">
                        <option value="pending" <%= rs.getString("status").equals("pending") ? "selected" : "" %>>Pending</option>
                        <option value="completed" <%= rs.getString("status").equals("completed") ? "selected" : "" %>>Completed</option>
                    </select>
                </div>

                <button type="submit" class="btn-save">Save Changes</button>
            </form>

            <a href="index.jsp" class="back-link">Cancel and return to Dashboard</a>
        </div>
    </div>

</body>
</html>