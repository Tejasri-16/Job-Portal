<html>
<head>
    <title>Admin Login</title>
</head>
<body>

<h2>Admin Login</h2>

<%
String msg = request.getParameter("msg");
if ("invalid".equals(msg)) {
%>
<p style="color:red;">Invalid credentials</p>
<%
}
%>

<form action="AdminLoginServlet" method="post">
    Email: <input type="text" name="email"><br><br>
    Password: <input type="password" name="password"><br><br>

    <button type="submit">Login</button>
</form>

</body>
</html>