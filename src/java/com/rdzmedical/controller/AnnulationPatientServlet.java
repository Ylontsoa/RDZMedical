package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/annulationPatient")
public class AnnulationPatientServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user   = (User) session.getAttribute("user");
        String idUser = user.getId();

        // Récupère et supprime le message de succès en session
        String success = (String) session.getAttribute("successAnnulation");
        if (success != null) {
            req.setAttribute("successAnnulation", success);
            session.removeAttribute("successAnnulation");
        }

        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<RendezVous> mesRdv = dao.getUpcomingRdvByPatient(idUser);
            req.setAttribute("mesRdv", mesRdv);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("mesRdv", new java.util.ArrayList<>());
        }

        req.getRequestDispatcher("/WEB-INF/jsp/patient/annulationPatient.jsp")
           .forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String idRdv = req.getParameter("id");

        if (idRdv != null && !idRdv.trim().isEmpty()) {
            try {
                RendezVousDAO dao = new RendezVousDAO();

                // ✅ Récupérer le RDV AVANT annulation pour l'email
                RendezVous rdv = dao.findById(idRdv.trim());

                boolean ok = dao.annuler(idRdv.trim());

                if (ok) {
                    session.setAttribute("successAnnulation",
                        "Le rendez-vous #" + idRdv + " a été annulé avec succès.");

                    // ✅ Envoyer l'email au PATIENT
                    if (rdv != null) {
                        PatientDAO patientDAO = new PatientDAO();
                        Patient patient = patientDAO.getPatientById(rdv.getIdpat());

                        if (patient != null && patient.getEmail() != null
                                && !patient.getEmail().isEmpty()) {

                            String subject = "Votre rendez-vous a été annulé — DocCare";
                            String body    =
                                "Bonjour " + patient.getNomPat() + ",\n\n"
                                + "Votre rendez-vous avec le Dr " + rdv.getNomMedecin()
                                + " (" + rdv.getSpecialite() + ")"
                                + " prévu le " + rdv.getDateRdv()
                                + " a bien été ANNULÉ.\n\n"
                                + "Pour toute question, contactez votre médecin.\n\n"
                                + "L'équipe DocCare";

                            try {
                                EmailServlet.envoyerEmail(patient.getEmail(), subject, body);
                            } catch (Exception mailEx) {
                                mailEx.printStackTrace(); // log sans bloquer
                            }
                        }
                    }
                }

            } catch (Exception e) {
                e.printStackTrace();
            }
        }

        resp.sendRedirect(req.getContextPath() + "/annulationPatient");
    }
}