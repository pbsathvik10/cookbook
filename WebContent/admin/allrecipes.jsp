<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.cookbook.model.Recipe" %>

<%
    List<Recipe> recipes = (List<Recipe>) request.getAttribute("recipes");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>All Recipes</title>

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
            width: 900px;
            margin: 50px auto;
            background: #ffffffdd;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.15);
            backdrop-filter: blur(10px);
        }

        h2 {
            text-align: center;
            color: #8e440b;
            font-size: 32px;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-radius: 15px;
            overflow: hidden;
        }

        th, td {
            padding: 14px;
            text-align: left;
            border-bottom: 1px solid #f2c9a8;
        }

        th {
            background: #ffd9ba;
            color: #6d3b0a;
            font-size: 18px;
        }

        td {
            background: #fff7ef;
        }

        .no-data {
            text-align: center;
            padding: 20px;
            font-size: 20px;
            color: #8e440b;
        }
    </style>
</head>

<body>

<div class="navbar">
    <a href="<%= request.getContextPath() %>/">Home</a>
    <a href="<%= request.getContextPath() %>/admin/allrecipes.jsp">Admin</a>
</div>

<div class="container">

    <h2>All Recipes</h2>

    <%
        if (recipes == null || recipes.isEmpty()) {
    %>

    <div class="no-data">No recipes found!</div>

    <% } else { %>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Cook Time</th>
            <th>Calories</th>
            <th>Chef</th>
        </tr>

        <% for (Recipe r : recipes) { %>
            <tr>
                <td><%= r.getRecipeId() %></td>
                <td><%= r.getTitle() %></td>
                <td><%= r.getCookTime() %> mins</td>
                <td><%= r.getTotalCalories() %></td>
                <td><%= r.getChefId() %></td>
            </tr>
        <% } %>

    </table>

    <% } %>

</div>

</body>
</html>
