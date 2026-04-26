package com.rdzmedical.controller;

import com.rdzmedical.dao.UserDAO;
import com.rdzmedical.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()) {

            request.setAttribute("error", "Veuillez remplir tous les champs.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        try {
            UserDAO dao = new UserDAO();
            User user = dao.login(username.trim(), password.trim());

            if (user != null) {

                HttpSession session = request.getSession(true);

                // IMPORTANT : stocker l'objet User complet
                session.setAttribute("user", user);

                // garder aussi userId et role si besoin
                session.setAttribute("userId", user.getId());
                session.setAttribute("role", user.getRole());

                response.sendRedirect(request.getContextPath() + "/redirect.jsp");

            } else {
                request.setAttribute("error", "Identifiants incorrects.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("error",
                    "Erreur serveur : " + e.getMessage());

            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}