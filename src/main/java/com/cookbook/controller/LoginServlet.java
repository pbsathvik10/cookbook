package com.cookbook.controller;

import com.cookbook.dao.UserDAO;
import com.cookbook.dao.UserDAOImpl;
import com.cookbook.model.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import java.io.IOException;

@WebServlet(name="LoginServlet", urlPatterns={"/login"})
public class LoginServlet extends HttpServlet {

    private UserDAO userDao = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");

        try {
            User user = userDao.findByUsernameAndPassword(username, password);

            if (user != null) {

                HttpSession session = req.getSession();
                session.setAttribute("user", user);

                // IMPORTANT FIX: REDIRECT BASED ON ROLE
                if (user.getRole().equals("ADMIN")) {
                    resp.sendRedirect(req.getContextPath() + "/admin/view-recipes.jsp");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/recipes");
                }

            } else {
                req.setAttribute("error", "Invalid credentials");
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
