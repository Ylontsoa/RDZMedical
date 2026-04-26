package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/annulation")
public class AnnulationServlet extends HttpServlet {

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
        if (user == null || role == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<RendezVous> liste;

            if ("PATIENT".equalsIgnoreCase(role)) {
                liste = dao.getUpcomingRdvByPatient(user.getId());
            } else if ("MEDECIN".equalsIgnoreCase(role)) {
                liste = dao.getUpcomingRdvByMedecin(user.getId());
            } else {
                liste = dao.findAll();
            }

            request.setAttribute("listeRDV", liste);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger les rendez-vous.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/patient/annuler-rdv.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String idrdv = request.getParameter("idrdv");
        if (idrdv != null && !idrdv.trim().isEmpty()) {
            try {
                RendezVousDAO dao = new RendezVousDAO();
                dao.annuler(idrdv.trim());
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Erreur lors de l'annulation.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/annulation");
    }
}