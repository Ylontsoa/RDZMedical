package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/top-medecins")
public class AdminTopMedecinsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");

        if (user == null || !"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<Object[]> top5 = dao.getTop5Medecins();
            request.setAttribute("top5", top5);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("top5", new ArrayList<>());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/admin/top-medecins.jsp")
               .forward(request, response);
    }
}