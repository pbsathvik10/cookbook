package com.cookbook.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Ingredient;
import com.cookbook.model.Recipe;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class AdminUpdateRecipeServlet
 */
@WebServlet("/AdminUpdateRecipeServlet")
public class AdminUpdateRecipeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminUpdateRecipeServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub


        try {
            // Read form fields
            int recipeId = Integer.parseInt(request.getParameter("recipe_id"));
            String title = request.getParameter("title");
            String instructions = request.getParameter("instructions");
            int cookTime = Integer.parseInt(request.getParameter("cook_time"));
            int calories = Integer.parseInt(request.getParameter("total_calories"));
            int chefId = Integer.parseInt(request.getParameter("chef_id"));

            // Ingredients textarea -> split line by line
            String ingredientsText = request.getParameter("ingredients");
            String[] ingNames = ingredientsText.split("\\r?\\n"); // split by new line

            List<Ingredient> ingredientList = new ArrayList<>();

            for (String ing : ingNames) {
                if (!ing.trim().isEmpty()) {
                    Ingredient ingredient = new Ingredient();
                    ingredient.setName(ing.trim());
                    ingredientList.add(ingredient);
                }
            }

            // Build Recipe object
            Recipe recipe = new Recipe();
            recipe.setRecipeId(recipeId);
            recipe.setTitle(title);
            recipe.setInstructions(instructions);
            recipe.setCookTime(cookTime);
            recipe.setTotalCalories(calories);
            recipe.setChefId(chefId);
            recipe.setIngredients(ingredientList);

            // DAO update
            RecipeDAO dao = new RecipeDAOImpl();
            boolean updated = dao.updateRecipe(recipe);

            if (updated) {
                response.sendRedirect("admin/update-recipe.jsp?msg=Recipe updated successfully");
            } else {
                response.sendRedirect("admin/update-recipe.jsp?msg=Update failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/update-recipe.jsp?msg=Error updating recipe");
        }
    }

}
