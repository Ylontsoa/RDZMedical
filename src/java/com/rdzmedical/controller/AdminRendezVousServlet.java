package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/rendezvous")
public class AdminRendezVousServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }
        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");
        if (user == null || !"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        String action = request.getParameter("action");
        String id     = request.getParameter("id");

        if (action != null && id != null && !id.trim().isEmpty()) {
            try {
                RendezVousDAO dao = new RendezVousDAO();
                switch (action) {
                    case "confirmer":
                        dao.confirmer(id.trim());
                        request.setAttribute("success", "RDV #" + id + " confirmé avec succès.");
                        break;
                    case "annuler":
                        dao.annuler(id.trim());
                        request.setAttribute("success", "RDV #" + id + " annulé avec succès.");
                        break;
                    case "delete":
                        dao.deleteRdv(id.trim());
                        request.setAttribute("success", "RDV #" + id + " supprimé définitivement.");
                        break;
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Erreur lors de l'opération : " + e.getMessage());
            }
        }

        // Recharge la liste complète
        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<RendezVous> liste = dao.findAll();
            request.setAttribute("rendezvous", liste);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger les rendez-vous.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/admin/rendezvous.jsp")
               .forward(request, response);
    }
}