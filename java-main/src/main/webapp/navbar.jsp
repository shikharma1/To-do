<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<style>
    :root {
        --brand-dark: #2f2c27;
        --brand-primary: #a1887f;
        --bg-body: #f8fafc;
        --surface: #ffffff;
        --border: #e0e6ed;
        --text-dark: #1f2937;
        --text-light: #6b7280;
        --accent-hover: #d0bfb4;
    }

    body {
        font-family: 'Inter', 'Segoe UI', sans-serif;
        background-color: var(--bg-body);
        margin: 0;
        color: var(--text-dark);
    }

    /* Premium Navbar */
    .navbar {
        background: var(--brand-dark);
        height: 70px;
        padding: 0 50px;
        display: flex;
        align-items: center;
        justify-content: space-between;
        border-bottom: 2px solid rgba(255,255,255,0.08);
        box-shadow: 0 4px 8px rgba(0,0,0,0.15);
    }

    .nav-left {
        display: flex;
        align-items: center;
        gap: 40px;
    }

    .brand {
        color: #fff;
        text-decoration: none;
        font-size: 1.3rem;
        font-weight: 700;
        letter-spacing: 1px;
        text-transform: uppercase;
    }

    .nav-links {
        display: flex;
        gap: 25px;
    }

    .nav-links a {
        color: #c9c9c9;
        text-decoration: none;
        font-size: 0.95rem;
        font-weight: 500;
        padding-bottom: 4px;
        transition: color 0.25s, border-bottom 0.25s;
        border-bottom: 2px solid transparent;
    }

    .nav-links a:hover {
        color: #fff;
        border-bottom: 2px solid var(--brand-primary);
    }

    .nav-links a.active {
        color: #fff;
        border-bottom: 2px solid var(--brand-primary);
    }

    .logout-btn {
        background: var(--brand-primary);
        color: #fff;
        padding: 10px 18px;
        border-radius: 6px;
        font-size: 0.9rem;
        text-decoration: none;
        transition: background 0.25s, transform 0.25s;
    }

    .logout-btn:hover {
        background: var(--accent-hover);
        transform: translateY(-2px);
    }

    /* Page container */
    .container {
        max-width: 1100px;
        margin: 40px auto;
        padding: 0 20px;
    }

    .page-title {
        font-size: 1.7rem;
        font-weight: 600;
        color: var(--brand-dark);
        margin-bottom: 25px;
        border-bottom: 2px solid var(--border);
        padding-bottom: 12px;
    }
</style>

<!-- Updated Navbar -->
<div class="navbar">
    <div class="nav-left">
        <a href="index.jsp" class="brand">ADMIN SYS</a>

        <div class="nav-links">
            <a href="index.jsp" class="active">Tasks</a>
        </div>
    </div>

    <a href="logout.jsp" class="logout-btn">Log Out</a>
</div>
