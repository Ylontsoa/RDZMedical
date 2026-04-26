package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/horaires")
public class HoraireServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User user = (User) session.getAttribute("user");
        if (user == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }

        String idmed = request.getParameter("idmed");
        if (idmed != null && !idmed.trim().isEmpty()) {
            MedecinDAO dao = new MedecinDAO();
            List<String[]> horaires = dao.getDisponibilites(idmed.trim());
            Medecin med = dao.getMedecinById(idmed.trim());
            if (med != null) request.setAttribute("nomMedecin", med.getNommed());
            request.setAttribute("horaires", horaires);
        }

        request.getRequestDispatcher("/WEB-INF/jsp/patient/horaires.jsp")
               .forward(request, response);
    }
}