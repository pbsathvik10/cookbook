<%-- 
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html><html><head><title>Admin - Recipes</title></head><body><h2>Admin - Recipes (CRUD )</h2>

<a href="add-recipe.jsp">add recipe</a> | <a href="update-recipe.jsp">update recipes</a>
</body></html>
--%>


<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin - Recipes (CRUD)</title>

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
            max-width: 900px;
            margin: 90px auto;
            background: #ffffffdd;
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.12);
            backdrop-filter: blur(10px);
        }

        h2 {
            color: #8e440b;
            font-size: 30px;
            margin-bottom: 18px;
            text-align: center;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 18px;
            margin-top: 20px;
        }

        .card {
            background: #fff8f4;
            padding: 18px;
            border-radius: 12px;
            border-left: 6px solid #e67e22;
            box-shadow: 0 4px 10px rgba(0,0,0,0.08);
            text-align: center;
        }

        .card h3 {
            margin: 6px 0 10px;
            color: #c45a00;
        }

        .card p {
            color: #6d3b0a;
            font-size: 14px;
            margin-bottom: 12px;
        }

        .card a {
            display: inline-block;
            padding: 10px 14px;
            background: #e67e22;
            color: #fff;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
        }

        .card a:hover { background:#cf711f; }
    </style>
</head>
<body>

<div class="navbar">
    <a href="<%= request.getContextPath() %>/">Home</a>
    <a href="<%= request.getContextPath() %>/login.jsp">Login</a>
</div>

<div class="container">
    <h2>Admin — Recipes (CRUD)</h2>

    <div class="grid">
        <div class="card">
            <h3>Add Recipe</h3>
            <p>Create a new recipe with ingredients and chef assignment.</p>
            <a href="add-recipe.jsp">Add</a>
        </div>

        <div class="card">
            <h3>View all Recipes</h3>
            <p>See all recipes, edit or delete from the list.</p>
         <a href="${pageContext.request.contextPath}/allrecipes">View All</a>


        </div>

        <div class="card">
            <h3>Update Recipe</h3>
            <p>Open the update form to change recipe details.</p>
            <a href="update-recipe.jsp">Update</a>
        </div>

        <div class="card">
            <h3>Delete Recipe</h3>
            <p>Remove recipes permanently from the system.</p>
            <a href="delete-recipe.jsp">Delete</a>
        </div>

        <div class="card">
            <h3>Manage Ingredients</h3>
            <p>Add / Edit / Remove ingredients available to recipes.</p>
            <a href="ingredients.jsp">Manage</a>
        </div>

        <div class="card">
            <h3>Manage Chefs</h3>
            <p>Add / Edit / Remove chef profiles linked to recipes.</p>
            <a href="chefs.jsp">Manage</a>
        </div>
    </div>
</div>

</body>
</html>
