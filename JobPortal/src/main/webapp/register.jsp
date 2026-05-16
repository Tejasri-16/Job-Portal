<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Register</title>

    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .container {
            background: white;
            padding: 30px;
            width: 320px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2 {
            margin-bottom: 10px;
        }

        .msg {
            color: red;
            margin-bottom: 10px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        button {
            width: 100%;
            padding: 10px;
            background: #3498db;
            border: none;
            color: white;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #2980b9;
        }

        .link {
            margin-top: 10px;
            display: block;
            font-size: 14px;
        }

        .success {
            color: green;
        }
    </style>
</head>

<body>

<div class="container">
    <h2>Register</h2>

    <%
        String msg = request.getParameter("msg");
        if ("error".equals(msg)) {
    %>
        <div class="msg">Registration Failed ❌</div>
    <%
        } else if ("success".equals(msg)) {
    %>
        <div class="success">Registered Successfully ✅</div>
    <%
        }
    %>

    <form action="RegisterServlet" method="post">
        <input type="text" name="name" placeholder="Enter Name" required>
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Register</button>
    </form>

    <a class="link" href="login.jsp">Already have an account? Login</a>
</div>

</body>
</html>