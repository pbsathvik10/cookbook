<%--
<%@ page import="java.util.*,com.cookbook.model.Recipe" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html><html><head><title>Recipes</title></head><body>
  <h2>Recipes</h2>
  <form action="${pageContext.request.contextPath}/recommend" method="get">
    <input name="ingredients" placeholder="comma separated ingredients (eg: egg,tomato)" style="width:300px"/>
    <button type="submit">Find</button>
  </form>
  <hr/>
  <ul>
  <% List<Recipe> recipes = (List<Recipe>)request.getAttribute("recipes"); 
     if (recipes != null) {
         for (Recipe r : recipes) { %>
             <li><a href="${pageContext.request.contextPath}/recipe?id=<%=r.getRecipeId()%>"><%=r.getTitle()%></a> - <%=r.getTotalCalories()%> kcal</li>
  <%       }
     } else { %>
       <li>No recipes loaded. Try clicking Find without ingredients to list all.</li>
  <% } %>
  </ul>
</body></html>
--%>

<%@ page import="java.util.*, com.cookbook.model.Recipe" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>CookBook - Recipes</title>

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
            width: 70%;
            margin: 50px auto;
            background: #ffffffdd;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 5px 15px #00000020;
            backdrop-filter: blur(10px);
        }

        h2 {
            text-align: center;
            color: #4e2a0b;
            font-size: 36px;
            margin-bottom: 20px;
        }

        .search-box {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-bottom: 25px;
        }

        .search-box input {
            width: 350px;
            padding: 12px;
            border-radius: 8px;
            border: 1px solid #d1a87f;
            font-size: 16px;
        }

        .search-box button {
            padding: 12px 20px;
            background: #e67e22;
            border: none;
            border-radius: 8px;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        .search-box button:hover {
            background: #cf711f;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            background: #fff8f2;
            padding: 18px;
            margin-bottom: 12px;
            border-left: 6px solid #e67e22;
            border-radius: 10px;
            font-size: 18px;
            box-shadow: 0 3px 8px #00000015;
        }

        li a {
            text-decoration: none;
            color: #d35400;
            font-weight: bold;
        }

        li a:hover {
            color: #a84300;
        }

        .empty-msg {
            text-align: center;
            font-size: 18px;
            margin-top: 20px;
            color: #6d3b0a;
        }
    </style>

</head>

<body>

<!-- Top Navigation Bar -->
<div class="navbar">
    <a href="index.jsp">Home</a>
    <a href="login.jsp">Login</a>
    <a href="recipes.jsp">Recipes</a>
    <a href="calorie-planner.jsp">Calorie Planner</a>
</div>

<!-- Main Recipes Container -->
<div class="container">

    <h2>Find Your Recipes</h2>

    <!-- Search Form -->
    <form action="<%= request.getContextPath() %>/recommend" method="get" class="search-box">
        <input name="ingredients" placeholder="Enter ingredients (eg: egg, tomato, rice)">
        <button type="submit">Search</button>
    </form>

    <ul>
        <%
            List<Recipe> recipes = (List<Recipe>) request.getAttribute("recipes");

            if (recipes != null && !recipes.isEmpty()) {
                for (Recipe r : recipes) {
        %>
                    <li>
                        <a href="<%= request.getContextPath() %>/recipe?id=<%= r.getRecipeId() %>">
                            <%= r.getTitle() %>
                        </a>
                        — <%= r.getTotalCalories() %> calories
                    </li>
        <%
                }
            } else {
        %>
            <div class="empty-msg">No recipes found. Try searching again.</div>
        <%
            }
        %>
    </ul>

</div>

</body>
</html>
