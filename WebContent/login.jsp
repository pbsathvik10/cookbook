<%-- <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html><head><title>Login</title></head>
<body>
  <h2>Login</h2>
  <form action="${pageContext.request.contextPath}/login" method="post">
    <label>Username: <input name="username"/></label><br/>
    <label>Password: <input name="password" type="password"/></label><br/>
    <button type="submit">Login</button>
  </form>
  <c:if test="${not empty error}"><div style="color:red">${error}</div></c:if>
</body></html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<!DOCTYPE html>
<html>
<head>
    <title>CookBook | Login</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(to right, #ffdac1, #ffe5c4);
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-box {
            background: white;
            padding: 30px 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            width: 350px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            color: #5a2d0c;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 8px 0 15px 0;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        button {
            background-color: #e67e22;
            color: white;
            padding: 12px;
            width: 100%;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }

        button:hover {
            background-color: #cf6e18;
        }

        .error {
            color: red;
            margin-top: 10px;
        }

        a {
            display: block;
            margin-top: 15px;
            color: #5a2d0c;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="login-box">
    <h2>Login</h2>

    <form action="${pageContext.request.contextPath}/login" method="post">

        <input type="text" name="username" placeholder="Enter username" required />

        <input type="password" name="password" placeholder="Enter password" required />

        <button type="submit">Login</button>
    </form>

    <c:if test="${not empty error}">
        <div class="error">${error}</div>
    </c:if>

    <a href="index.jsp">⬅ Back to Home</a>
</div>

</body>
</html>

 
