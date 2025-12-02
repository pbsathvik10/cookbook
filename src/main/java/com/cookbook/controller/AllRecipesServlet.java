package com.cookbook.controller;

import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Recipe;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/allrecipes")
public class AllRecipesServlet extends HttpServlet {

    private RecipeDAO recipeDAO = new RecipeDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            List<Recipe> recipes = recipeDAO.findAll();
            req.setAttribute("recipes", recipes);

            RequestDispatcher rd = req.getRequestDispatcher("/admin/allrecipes.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(500, "Internal Server Error");
        }
    }
}
