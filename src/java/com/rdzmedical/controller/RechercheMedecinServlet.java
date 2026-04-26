package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/searchMedecin")
public class RechercheMedecinServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User user = (User) session.getAttribute("user");
        if (user == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }

        String query = request.getParameter("query");
        MedecinDAO dao = new MedecinDAO();
        List<Medecin> liste;

        if (query != null && !query.trim().isEmpty()) {
            liste = dao.rechercher(query.trim());
        } else {
            liste = dao.getAllMedecins();
        }

        request.setAttribute("listeMedecins", liste);
        request.getRequestDispatcher("/WEB-INF/jsp/patient/searchMedecin.jsp")
               .forward(request, response);
    }
}