<%--
<%@ page import="com.cookbook.model.Recipe,com.cookbook.model.Ingredient" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html><html><head><title>Recipe Details</title></head><body>
  <h2>Recipe Details</h2>
  <% Recipe r = (Recipe)request.getAttribute("recipe"); 
     if (r != null) { %>
     <h3><%=r.getTitle()%></h3>
     <p>Cook time: <%=r.getCookTime()%> minutes</p>
     <p>Calories: <%=r.getTotalCalories()%> kcal</p>
     <h4>Ingredients:</h4>
     <ul>
     <% for (Ingredient i : r.getIngredients()) { %>
       <li><%=i.getName()%></li>
     <% } %>
     </ul>
     <h4>Instructions</h4>
     <p><%=r.getInstructions()%></p>
  <% } else { %>
     <p>Recipe not found.</p>
  <% } %>
</body></html>
--%>

<%@ page import="com.cookbook.model.Recipe,com.cookbook.model.Ingredient" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Recipe Details</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ffecd2, #fcb69f);
            margin: 0;
            padding: 0;
        }

        /* NAVBAR */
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

        /* MAIN CONTAINER */
        .container {
            max-width: 800px;
            background: #ffffffdd;
            margin: 60px auto;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000020;
            backdrop-filter: blur(10px);
        }

        h2 {
            text-align: center;
            color: #8e440b;
            font-size: 32px;
        }

        h3 {
            font-size: 26px;
            color: #c45a00;
            margin-bottom: 10px;
        }

        p {
            color: #4e2a0b;
            font-size: 18px;
        }

        h4 {
            margin-top: 20px;
            color: #8e440b;
            font-size: 22px;
        }

        ul {
            padding-left: 20px;
            font-size: 18px;
            color: #4e2a0b;
        }

        .back-btn {
            display: inline-block;
            margin-bottom: 20px;
            padding: 10px 20px;
            background: #e67e22;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: 0.3s;
        }

        .back-btn:hover {
            background: #cf711f;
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
    <h2>Recipe Details</h2>

    <%
        Recipe r = (Recipe) request.getAttribute("recipe");
        if (r != null) {
    %>

    <a class="back-btn" href="recipes.jsp">← Back to Recipes</a>

    <h3><%= r.getTitle() %></h3>

    <p><b>Cook Time:</b> <%= r.getCookTime() %> minutes</p>
    <p><b>Calories:</b> <%= r.getTotalCalories() %> kcal</p>

    <h4>Ingredients</h4>
    <ul>
        <% for (Ingredient i : r.getIngredients()) { %>
            <li><%= i.getName() %></li>
        <% } %>
    </ul>

    <h4>Instructions</h4>
    <p><%= r.getInstructions() %></p>

    <% } else { %>
        <p>Recipe not found.</p>
    <% } %>

</div>

</body>
</html>
