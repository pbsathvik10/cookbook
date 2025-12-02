<%--
<%@ page import="java.util.*,com.cookbook.model.Recipe" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html><html><head><title>Calorie Planner</title></head><body>
  <h2>Calorie Based Meal Planner</h2>
  <form action="${pageContext.request.contextPath}/calorie-planner" method="get">
    <label>Daily calorie limit: <input name="limit"/></label>
    <button type="submit">Show Plans</button>
  </form>
  <hr/>
  <ul>
  <% List<Recipe> plans = (List<Recipe>)request.getAttribute("plans"); 
     if (plans != null) {
         for (Recipe r : plans) { %>
             <li><a href="${pageContext.request.contextPath}/recipe?id=<%=r.getRecipeId()%>"><%=r.getTitle()%></a> - <%=r.getTotalCalories()%> kcal</li>
  <%       }
     } else { %>
       <li>No plans. Submit a limit to see recipes.</li>
  <% } %>
  </ul>
</body></html>
--%>

<%@ page import="java.util.*,com.cookbook.model.Recipe" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Calorie Planner</title>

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
            margin-bottom: 20px;
        }

        form {
            margin-bottom: 25px;
            display: flex;
            justify-content: center;
            gap: 10px;
        }

        input {
            padding: 10px;
            width: 180px;
            border-radius: 6px;
            border: 1px solid #d88b4a;
        }

        button {
            padding: 10px 20px;
            background: #e67e22;
            border: none;
            color: white;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #cf711f;
        }

        ul {
            list-style: none;
            padding: 0;
        }

        li {
            background: #fffaf4;
            margin: 10px 0;
            padding: 12px 18px;
            border-radius: 10px;
            box-shadow: 0 3px 8px #00000010;
            font-size: 17px;
        }

        li a {
            text-decoration: none;
            color: #c45a00;
            font-weight: bold;
        }

        li a:hover {
            color: #8e440b;
        }
    </style>
</head>

<body>

<div class="navbar">
    <a href="login.jsp">Login</a>
    <a href="recipes.jsp">Recipes</a>
    <a href="calorie-planner.jsp" style="color:#d35400;">Calorie Planner</a>
</div>

<div class="container">
    <h2>Calorie Based Meal Planner</h2>

    <form action="${pageContext.request.contextPath}/calorie-planner" method="get">
        <input type="number" name="limit" placeholder="Enter calorie limit" required />
        <button type="submit">Show Plans</button>
    </form>

    <ul>
        <%
            List<Recipe> plans = (List<Recipe>) request.getAttribute("plans");
            if (plans != null) {
                for (Recipe r : plans) {
        %>
            <li>
                <a href="${pageContext.request.contextPath}/recipe?id=<%=r.getRecipeId()%>">
                    <%= r.getTitle() %>
                </a>
                – <%= r.getTotalCalories() %> kcal
            </li>
        <% 
                }
            } else { 
        %>
            <li>No plans. Submit a limit to see recipes.</li>
        <% } %>
    </ul>
</div>

</body>
</html>
