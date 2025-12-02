package com.cookbook.controller;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Ingredient;
import com.cookbook.model.Recipe;

@WebServlet(name="AdminRecipeServlet", urlPatterns={"/admin/recipes"})
public class AdminRecipeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // admin pages would be protected in full app; here just forward to view
        req.getRequestDispatcher("/admin/view-recipes.jsp").forward(req, resp);
    }
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            // FIXED: USE JSP PARAMETER NAMES
            String title = req.getParameter("title");
            String instructions = req.getParameter("instructions");

            int cookTime = Integer.parseInt(req.getParameter("cook_time"));
            int calories = Integer.parseInt(req.getParameter("total_calories"));
            int chefId = Integer.parseInt(req.getParameter("chef_id"));

            // Ingredients (multiple)
            String[] ingNames = req.getParameterValues("ingredients");

            List<Ingredient> ingredientList = new ArrayList<>();
            if (ingNames != null) {
                for (String name : ingNames) {
                    if (name != null && !name.trim().isEmpty()) {
                        Ingredient ing = new Ingredient();
                        ing.setName(name.trim());
                        ingredientList.add(ing);
                    }
                }
            }

            // Build Recipe object
            Recipe recipe = new Recipe();
            recipe.setTitle(title);
            recipe.setInstructions(instructions);
            recipe.setCookTime(cookTime);
            recipe.setTotalCalories(calories);
            recipe.setChefId(chefId);
            recipe.setIngredients(ingredientList);

            // DAO
            RecipeDAO dao = new RecipeDAOImpl();

            // FIXED: CALL addRecipe() ONLY ONCE
            boolean added = dao.addRecipe(recipe);

            if (added) {
                resp.sendRedirect("view-recipes.jsp?msg=success");
            } else {
                resp.sendRedirect("add-recipe.jsp?msg=error");
            }

        } catch (Exception e) {
            throw new ServletException("Error while adding recipe", e);
        }
    

    }
}
