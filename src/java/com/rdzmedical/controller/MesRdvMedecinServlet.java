package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/mesRdvMedecin")
public class MesRdvMedecinServlet extends HttpServlet {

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
            RendezVousDAO dao = new RendezVousDAO();
            // On passe l'id du USER en String
            List<RendezVous> listeRDV = dao.getUpcomingRdvByMedecin(
                    String.valueOf(user.getId()));
            request.setAttribute("listeRDV", listeRDV);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger les rendez-vous.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/liste-rdv.jsp")
               .forward(request, response);
    }
}