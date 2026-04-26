package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/medecinDashboard")
public class MedecinServlet extends HttpServlet {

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
        if (user == null || !"MEDECIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            RendezVousDAO rdvDAO     = new RendezVousDAO();
            MedecinDAO   medecinDAO  = new MedecinDAO();

            // Infos du médecin connecté
            Medecin medecin = medecinDAO.getMedecinByUserId(user.getId());
            request.setAttribute("medecin", medecin);

            // Statistiques
            request.setAttribute("totalRDV",       rdvDAO.countByMedecin(user.getId()));
            request.setAttribute("rdvAVenir",       rdvDAO.countUpcomingByMedecin(user.getId()));
            request.setAttribute("totalPatients",   rdvDAO.countDistinctPatientsByMedecin(user.getId()));

            // Prochains rendez-vous
            request.setAttribute("prochainRDV",
                rdvDAO.getUpcomingRdvByMedecin(user.getId()));

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du chargement du tableau de bord.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/medecin_dashboard.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}