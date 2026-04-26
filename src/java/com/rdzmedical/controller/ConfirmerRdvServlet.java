package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/confirmerRdv")
public class ConfirmerRdvServlet extends HttpServlet {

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

        String idrdv = request.getParameter("idrdv");
        if (idrdv != null && !idrdv.trim().isEmpty()) {
            try {
                RendezVousDAO dao = new RendezVousDAO();

                // ✅ Récupérer le RDV AVANT de confirmer pour avoir les infos
                RendezVous rdv = dao.findById(idrdv.trim());

                boolean ok = dao.confirmer(idrdv.trim());

                // ✅ Envoyer l'email au PATIENT après confirmation
                if (ok && rdv != null) {
                    PatientDAO patientDAO = new PatientDAO();
                    Patient patient = patientDAO.getPatientById(rdv.getIdpat());

                    if (patient != null && patient.getEmail() != null
                            && !patient.getEmail().isEmpty()) {

                        String subject = "Votre rendez-vous est confirmé — DocCare";
                        String body    =
                            "Bonjour " + patient.getNomPat() + ",\n\n"
                            + "Votre rendez-vous avec le Dr " + rdv.getNomMedecin()
                            + " (" + rdv.getSpecialite() + ")"
                            + " prévu le " + rdv.getDateRdv()
                            + " a bien été CONFIRMÉ.\n\n"
                            + "Merci de votre confiance.\n\nL'équipe DocCare";

                        try {
                            EmailServlet.envoyerEmail(patient.getEmail(), subject, body);
                        } catch (Exception mailEx) {
                            mailEx.printStackTrace(); // log sans bloquer
                        }
                    }
                }

            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(request.getContextPath() + "/mesRdvMedecin");
    }
}