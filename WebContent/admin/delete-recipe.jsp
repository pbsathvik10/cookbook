<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Recipe</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ffecd2, #fcb69f);
            margin: 0;
            padding: 0;
        }

        .navbar {
            background: #ffffffaa;
            padding: 15px 40px;
            display: flex;
            justify-content: flex-end;
            gap: 25px;
            backdrop-filter: blur(8px);
            border-bottom: 2px solid #ffe0c2;
        }

        .navbar a {
            text-decoration: none;
            color: #333;
            font-size: 18px;
            font-weight: bold;
        }

        .container {
            width: 500px;
            margin: 70px auto;
            background: #ffffffdd;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #8e440b;
            margin-bottom: 20px;
            font-size: 30px;
        }

        label {
            font-weight: bold;
            color: #6d3b0a;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #d7a97b;
            border-radius: 8px;
            font-size: 14px;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #e74c3c;
            border: none;
            color: white;
            border-radius: 10px;
            font-size: 18px;
            cursor: pointer;
            font-weight: bold;
        }

        .btn:hover {
            background: #c0392b;
        }

        .msg {
            text-align: center;
            margin-top: 15px;
            font-size: 18px;
            color: green;
        }

        .error {
            text-align: center;
            margin-top: 15px;
            font-size: 18px;
            color: red;
        }
    </style>
</head>

<body>

<div class="navbar">
    <a href="<%= request.getContextPath() %>/">Home</a>
    <a href="<%= request.getContextPath() %>/admin/allrecipes.jsp">Admin</a>
</div>

<div class="container">

    <h2>Delete Recipe</h2>

    <form action="${pageContext.request.contextPath}/AdminDeleteRecipeServlet" method="post">
        <label>Enter Recipe ID to Delete:</label>
        <input type="number" name="recipe_id" required>

        <button class="btn" type="submit">Delete Recipe</button>
    </form>

    <% if (request.getParameter("msg") != null) { %>
        <p class="msg"><%= request.getParameter("msg") %></p>
    <% } %>

    <% if (request.getParameter("error") != null) { %>
        <p class="error"><%= request.getParameter("error") %></p>
    <% } %>

</div>

</body>
</html>
