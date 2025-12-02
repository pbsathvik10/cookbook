<%-- -<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!doctype html>
<html>
<body>

<h2>Update Recipe</h2>

<form action="${pageContext.request.contextPath}/AdminUpdateRecipeServlet" method="post">

    <label>Recipe ID:</label>
    <input type="number" name="recipe_id" required><br><br>

    <label>Title:</label>
    <input type="text" name="title" required><br><br>

    <label>Cook Time (minutes):</label>
    <input type="number" name="cook_time" required><br><br>

    <label>Total Calories:</label>
    <input type="number" name="total_calories" required><br><br>

    <label>Chef ID:</label>
    <input type="number" name="chef_id" required><br><br>

    <label>Ingredients (each line is one ingredient):</label><br>
    <textarea name="ingredients" rows="5" cols="40" required></textarea><br><br>

    <label>Instructions:</label><br>
    <textarea name="instructions" rows="5" cols="40" required></textarea><br><br>

    <button type="submit">Update Recipe</button>
</form>

<%
    if (request.getParameter("msg") != null) {
%>
    <p style="color: green;"><%= request.getParameter("msg") %></p>
<%
    }
%>

</body>
</html>--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Recipe</title>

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
            width: 600px;
            margin: 70px auto;
            background: #ffffffdd;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            backdrop-filter: blur(10px);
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

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #d7a97b;
            border-radius: 8px;
            font-size: 14px;
        }

        textarea {
            resize: none;
        }

        .btn {
            width: 100%;
            padding: 12px;
            background: #e67e22;
            border: none;
            color: white;
            border-radius: 10px;
            font-size: 18px;
            cursor: pointer;
            font-weight: bold;
        }

        .btn:hover {
            background: #cf711f;
        }

        .msg {
            text-align: center;
            margin-top: 15px;
            font-size: 18px;
            color: green;
        }
    </style>
</head>

<body>

<div class="navbar">
    <a href="<%= request.getContextPath() %>/">Home</a>
    <a href="<%= request.getContextPath() %>/admin/allrecipes.jsp">Admin</a>
</div>

<div class="container">
    <h2>Update Recipe</h2>

    <form action="${pageContext.request.contextPath}/AdminUpdateRecipeServlet" method="post">

        <label>Recipe ID:</label>
        <input type="number" name="recipe_id" required>

        <label>Title:</label>
        <input type="text" name="title" required>

        <label>Cook Time (minutes):</label>
        <input type="number" name="cook_time" required>

        <label>Total Calories:</label>
        <input type="number" name="total_calories" required>

        <label>Chef ID:</label>
        <input type="number" name="chef_id" required>

        <label>Ingredients (each line is one ingredient):</label>
        <textarea name="ingredients" rows="5" required></textarea>

        <label>Instructions:</label>
        <textarea name="instructions" rows="5" required></textarea>

        <button class="btn" type="submit">Update Recipe</button>

    </form>

    <%
        if (request.getParameter("msg") != null) {
    %>
        <p class="msg"><%= request.getParameter("msg") %></p>
    <%
        }
    %>

</div>

</body>
</html>


