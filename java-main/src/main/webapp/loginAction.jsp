<%@ page language="java" %>

<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    if ("admin".equals(username) && "admin123".equals(password)) {
        session.setAttribute("admin", "true");
        response.sendRedirect("index.jsp");
    } else {
        response.sendRedirect("login.jsp?msg=invalid");
    }
%>
