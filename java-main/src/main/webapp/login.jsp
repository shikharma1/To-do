<!-- New Modern Clean Admin Login UI -->
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <style>
        body {
            font-family: "Segoe UI", sans-serif;
            background: linear-gradient(135deg, #e3f2fd, #bbdefb);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .login-box {
            width: 380px;
            padding: 40px;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
            text-align: center;
        }

        .login-box h2 {
            margin-bottom: 25px;
            font-size: 1.9rem;
            font-weight: 700;
            color: #1e3a8a;
        }

        .input-field {
            width: 100%;
            padding: 14px;
            margin: 12px 0;
            border-radius: 10px;
            border: 1px solid #cbd5e1;
            background: #f8fafc;
            font-size: 1rem;
            transition: 0.2s;
        }

        .input-field:focus {
            border-color: #3b82f6;
            background: #ffffff;
            box-shadow: 0 0 0 3px rgba(59,130,246,0.25);
            outline: none;
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: #1e40af;
            color: white;
            border: none;
            border-radius: 10px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            margin-top: 18px;
            transition: 0.2s;
        }

        .login-btn:hover {
            background: #1e3a8a;
        }

        .error {
            margin-top: 15px;
            padding: 12px;
            background: #fee2e2;
            color: #b91c1c;
            border-left: 4px solid #b91c1c;
            border-radius: 6px;
            font-size: 0.9rem;
        }
    </style>
</head>

<body>

<div class="login-box">
    <h2>Admin Login</h2>

    <form action="loginAction.jsp" method="post">
        <input type="text" name="username" placeholder="Username" class="input-field" required>
        <input type="password" name="password" placeholder="Password" class="input-field" required>
        <button type="submit" class="login-btn">Sign In</button>
    </form>

    <% String msg = request.getParameter("msg");
       if ("invalid".equals(msg)) { %>
        <p class="error">Invalid Credentials Provided</p>
    <% } %>
</div>

</body>
</html>
