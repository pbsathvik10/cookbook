package com.cookbook.controller;
import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Recipe;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;
import java.util.*;

@WebServlet(name="CaloriePlannerServlet", urlPatterns={"/calorie-planner"})
public class CaloriePlannerServlet extends HttpServlet {
    private RecipeDAO recipeDao = new RecipeDAOImpl();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String limitStr = req.getParameter("limit"); int limit = 0;
        try {
            if (limitStr != null) limit = Integer.parseInt(limitStr);
            List<Recipe> all = recipeDao.findAll();
            List<Recipe> matched = new ArrayList<>();
            for (Recipe r: all) {
                if (limit == 0 || r.getTotalCalories() <= limit) matched.add(r);
            }
            req.setAttribute("plans", matched);
            req.getRequestDispatcher("/calorie-planner.jsp").forward(req, resp);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
