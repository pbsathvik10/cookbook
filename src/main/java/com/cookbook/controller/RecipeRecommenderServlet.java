package com.cookbook.controller;
import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Recipe;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.util.*;

@WebServlet(name="RecipeRecommenderServlet", urlPatterns={"/recommend"})
public class RecipeRecommenderServlet extends HttpServlet {
    private RecipeDAO recipeDao = new RecipeDAOImpl();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // expects ingredient names as comma separated "ingredients" param
        String ingParam = req.getParameter("ingredients");
        try {
            List<Recipe> all = recipeDao.findAll();
            List<Recipe> matched = new ArrayList<>();
            if (ingParam == null || ingParam.trim().isEmpty()) {
                matched = all;
            } else {
                Set<String> have = new HashSet<>();
                for (String s : ingParam.split(",")) have.add(s.trim().toLowerCase());
                // naive matching: include recipe if any ingredient name appears in recipe title or else
                for (Recipe r : all) {
                    if (have.stream().anyMatch(h -> r.getTitle().toLowerCase().contains(h))) matched.add(r);
                }
            }
            req.setAttribute("recipes", matched);
            req.getRequestDispatcher("/recipes.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
