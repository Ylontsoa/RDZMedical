package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/annulationMedecin")
public class AnnulationMedecinServlet extends HttpServlet {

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
            List<RendezVous> listeRDV = dao.getUpcomingRdvByMedecin(
                    String.valueOf(user.getId()));
            request.setAttribute("listeRDV", listeRDV);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger les rendez-vous.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/annuler-rdv.jsp")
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
        String role = (String) session.getAttribute("role");
        if (user == null || !"MEDECIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String idrdv  = request.getParameter("idrdv");
        String action = request.getParameter("action"); // "annuler" ou "confirmer"

        if (idrdv != null && !idrdv.trim().isEmpty()) {
            idrdv = idrdv.trim();
            try {
                RendezVousDAO rdvDAO = new RendezVousDAO();
                PatientDAO    patDAO = new PatientDAO();

                // Récupérer le RDV AVANT modification pour avoir les infos patient
                RendezVous rdv = rdvDAO.findById(idrdv);

                if (rdv == null) {
                    request.setAttribute("error", "Rendez-vous introuvable.");
                } else {
                    // Récupérer l'email du patient
                    Patient patient = patDAO.getPatientById(rdv.getIdpat());
                    String emailPatient = (patient != null) ? patient.getEmail() : null;

                    boolean isConfirmer = "confirmer".equalsIgnoreCase(action);

                    if (isConfirmer) {
                        // ── CONFIRMATION ──────────────────────────────────────
                        rdvDAO.confirmer(idrdv);
                        request.setAttribute("success",
                            "Le rendez-vous #" + idrdv + " a été confirmé avec succès.");

                        // Email au patient — confirmation
                        if (emailPatient != null && !emailPatient.isEmpty()) {
                            try {
                                String sujet = "✅ Rendez-vous confirmé — DocCare";
                                String corps =
                                    "Bonjour " + rdv.getNomPatient() + ",\n\n" +
                                    "Votre rendez-vous avec le Dr " + user.getNom() +
                                    " (" + rdv.getSpecialite() + ")" +
                                    " prévu le " + rdv.getDateRdv() +
                                    " a été CONFIRMÉ.\n\n" +
                                    "Merci de votre confiance.\n\nL'équipe DocCare";
                                EmailServlet.envoyerEmail(emailPatient, sujet, corps);
                            } catch (Exception mailEx) {
                                mailEx.printStackTrace();
                                // L'email échoue silencieusement, l'action reste valide
                            }
                        }

                    } else {
                        // ── ANNULATION (action par défaut) ────────────────────
                        rdvDAO.annuler(idrdv);
                        request.setAttribute("success",
                            "Le rendez-vous #" + idrdv + " a été annulé avec succès.");

                        // Email au patient — annulation
                        if (emailPatient != null && !emailPatient.isEmpty()) {
                            try {
                                String sujet = "❌ Rendez-vous annulé — DocCare";
                                String corps =
                                    "Bonjour " + rdv.getNomPatient() + ",\n\n" +
                                    "Nous vous informons que votre rendez-vous avec le Dr " +
                                    user.getNom() +
                                    " (" + rdv.getSpecialite() + ")" +
                                    " prévu le " + rdv.getDateRdv() +
                                    " a été ANNULÉ par votre médecin.\n\n" +
                                    "Pour reprendre un rendez-vous, connectez-vous sur DocCare.\n\n" +
                                    "L'équipe DocCare";
                                EmailServlet.envoyerEmail(emailPatient, sujet, corps);
                            } catch (Exception mailEx) {
                                mailEx.printStackTrace();
                            }
                        }
                    }
                }

            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Erreur lors de l'opération.");
            }

        } else {
            request.setAttribute("error", "Identifiant du rendez-vous manquant.");
        }

        // Recharge la liste après action
        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<RendezVous> listeRDV = dao.getUpcomingRdvByMedecin(
                    String.valueOf(user.getId()));
            request.setAttribute("listeRDV", listeRDV);
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/annuler-rdv.jsp")
               .forward(request, response);
    }
}