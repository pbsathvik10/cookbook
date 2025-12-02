package com.cookbook.controller;
import com.cookbook.dao.RecipeDAO;
import com.cookbook.dao.RecipeDAOImpl;
import com.cookbook.model.Recipe;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;

@WebServlet(name="RecipeDetailsServlet", urlPatterns={"/recipe"})
public class RecipeDetailsServlet extends HttpServlet {
    private RecipeDAO recipeDao = new RecipeDAOImpl();
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String id = req.getParameter("id");
        try {
            if (id != null) {
                Recipe r = recipeDao.findById(Integer.parseInt(id));
                req.setAttribute("recipe", r);
                req.getRequestDispatcher("/recipe-details.jsp").forward(req, resp);
            } else {
                resp.sendRedirect(req.getContextPath() + "/recipes.jsp");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
