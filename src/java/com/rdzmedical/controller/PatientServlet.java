package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/patientDashboard")
public class PatientServlet extends HttpServlet {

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
        if (user == null || !"PATIENT".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        try {
            RendezVousDAO rdvDAO     = new RendezVousDAO();
            PatientDAO   patientDAO  = new PatientDAO();

            // Infos du patient connecté
            Patient patient = patientDAO.getPatientByUserId(user.getId());
            request.setAttribute("patient", patient);

            // Statistiques
            request.setAttribute("totalRDV",       rdvDAO.countByPatient(user.getId()));
            request.setAttribute("rdvAVenir",       rdvDAO.countUpcomingByPatient(user.getId()));
            request.setAttribute("totalMedecins",   rdvDAO.countDistinctMedecinsByPatient(user.getId()));

            // Prochains rendez-vous
            request.setAttribute("prochainRDV",
                rdvDAO.getUpcomingRdvByPatient(user.getId()));

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du chargement du tableau de bord.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/patient/patient_dashboard.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}