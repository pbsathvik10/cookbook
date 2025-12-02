<%-- 
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html><html><body><h2>Add Recipe</h2>

<form action="${pageContext.request.contextPath}/admin/recipes" method="post">
    <label>Title:</label><br>
    <input type="text" name="title" required><br><br>

    <label>Instructions:</label><br>
    <textarea name="instructions" rows="6" cols="40" required></textarea><br><br>

    <label>Cook Time (minutes):</label><br>
    <input type="number" name="cook_time" required><br><br>

    <label>Total Calories:</label><br>
    <input type="number" name="total_calories" required><br><br>

    <label>Chef ID:</label><br>
    <input type="number" name="chef_id" required><br><br>
    
    <h3>Ingredients:</h3>

    <input type="text" name="ingredients" placeholder="Ingredient 1"><br>
    <input type="text" name="ingredients" placeholder="Ingredient 2"><br>
    <input type="text" name="ingredients" placeholder="Ingredient 3"><br>
    <input type="text" name="ingredients" placeholder="Ingredient 4"><br>

    <button type="submit">Add Recipe</button>
</form>
</body></html>
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Recipe</title>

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
            margin-top: 20px;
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

        .ingredients-group input {
            margin-bottom: 12px;
        }
    </style>
</head>
<body>

<div class="navbar">
    <a href="<%= request.getContextPath() %>/">Home</a>
    <a href="admin-recipes.jsp">Admin</a>
</div>

<div class="container">
    <h2>Add Recipe</h2>

    <form action="${pageContext.request.contextPath}/admin/recipes" method="post">

        <label>Title:</label>
        <input type="text" name="title" required>

        <label>Instructions:</label>
        <textarea name="instructions" rows="6" required></textarea>

        <label>Cook Time (minutes):</label>
        <input type="number" name="cook_time" required>

        <label>Total Calories:</label>
        <input type="number" name="total_calories" required>

        <label>Chef ID:</label>
        <input type="number" name="chef_id" required>

        <h3 style="color:#8e440b; margin-top:20px;">Ingredients</h3>

        <div class="ingredients-group">
            <input type="text" name="ingredients" placeholder="Ingredient 1">
            <input type="text" name="ingredients" placeholder="Ingredient 2">
            <input type="text" name="ingredients" placeholder="Ingredient 3">
            <input type="text" name="ingredients" placeholder="Ingredient 4">
        </div>

        <button class="btn" type="submit">Add Recipe</button>
    </form>
</div>

</body>
</html>
