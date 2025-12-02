<%--<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html><head><title>CookBook - Home</title></head>
<body>
  <h1>CookBook</h1>
  <a href="login.jsp">Login</a> | <a href="recipes.jsp">Recipes</a> | <a href="calorie-planner.jsp">Calorie Planner</a>
</body></html>
 --%>

 
 <%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CookBook - Home</title>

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
            transition: 0.3s;
        }

        .navbar a:hover {
            color: #d35400;
        }

        .container {
            text-align: center;
            margin-top: 120px;
        }

        h1 {
            font-size: 60px;
            margin-bottom: 10px;
            color: #4e2a0b;
            text-shadow: 2px 2px 5px #ffffff80;
        }

        p {
            font-size: 20px;
            color: #4e2a0b;
            margin-bottom: 40px;
        }

        .btn {
            padding: 14px 28px;
            background: #e67e22;
            color: white;
            border-radius: 8px;
            font-size: 20px;
            text-decoration: none;
            transition: 0.3s;
        }

        .btn:hover {
            background: #cf711f;
        }

        .features {
            margin-top: 60px;
            display: flex;
            justify-content: center;
            gap: 40px;
        }

        .card {
            background: #ffffffdd;
            padding: 25px;
            width: 260px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000020;
            backdrop-filter: blur(10px);
        }

        .card h3 {
            margin-bottom: 12px;
            color: #8e440b;
        }

        .card p {
            font-size: 16px;
            color: #6d3b0a;
        }
    </style>
</head>

<body>

<div class="navbar">
    <a href="login.jsp">Login</a>
    <a href="recipes.jsp">Recipes</a>
    <a href="calorie-planner.jsp">Calorie Planner</a>
</div>

<div class="container">
    <h1>CookBook</h1>
    <p>Your smart recipe recommender & meal planner</p>

    <a class="btn" href="recipes.jsp">Explore Recipes</a>

    <div class="features">
        <div class="card">
            <h3>Ingredient Finder</h3>
            <p>Enter ingredients you have and find recipes instantly.</p>
        </div>

        <div class="card">
            <h3>Calorie Planner</h3>
            <p>Plan your meals based on your calorie needs.</p>
        </div>

        <div class="card">
            <h3>Easy Cooking</h3>
            <p>Click on any recipe to view complete cooking steps.</p>
        </div>
    </div>
</div>

</body>
</html>
 