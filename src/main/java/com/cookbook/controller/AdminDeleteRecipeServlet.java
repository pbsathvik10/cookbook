package com.cookbook.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import com.cookbook.util.DBConnection;

@WebServlet("/AdminDeleteRecipeServlet")
public class AdminDeleteRecipeServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int recipeId = Integer.parseInt(request.getParameter("recipe_id"));

        try (Connection conn = DBConnection.getConnection()) {

            // If ingredients table exists → delete ingredients first
            try (PreparedStatement ps1 =
                         conn.prepareStatement("DELETE FROM ingredients WHERE recipe_id = ?")) {
                ps1.setInt(1, recipeId);
                ps1.executeUpdate();
            } catch (Exception ignored) {}

            // Delete recipe from recipes table
            PreparedStatement ps = conn.prepareStatement("DELETE FROM recipes WHERE recipe_id = ?");
            ps.setInt(1, recipeId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                response.sendRedirect("admin/delete-recipe.jsp?msg=Recipe deleted successfully!");
            } else {
                response.sendRedirect("admin/delete-recipe.jsp?error=Recipe ID not found.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("admin/delete-recipe.jsp?error=Something went wrong.");
        }
    }
}
