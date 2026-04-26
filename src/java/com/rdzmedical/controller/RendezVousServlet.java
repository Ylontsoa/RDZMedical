package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.UUID;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/prendreRdv")
public class RendezVousServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");
        if (user == null || !"PATIENT".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        MedecinDAO dao = new MedecinDAO();
        List<Medecin> listeMedecins = dao.getAllMedecins();
        request.setAttribute("listeMedecins", listeMedecins);
        request.getRequestDispatcher("/WEB-INF/jsp/patient/prendreRdv.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");
        if (user == null || !"PATIENT".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        String idmed   = request.getParameter("idmed");
        String dateStr = request.getParameter("dateRdv");

        if (idmed == null || idmed.trim().isEmpty() || dateStr == null || dateStr.trim().isEmpty()) {
            request.setAttribute("error", "Veuillez remplir tous les champs.");
        } else {
            try {
                PatientDAO patDAO = new PatientDAO();
                Patient patient = patDAO.getPatientByUserId(String.valueOf(user.getId()));

                if (patient == null) {
                    request.setAttribute("error", "Profil patient introuvable.");
                } else {
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
                    java.util.Date date = sdf.parse(dateStr);
                    Timestamp ts = new Timestamp(date.getTime());

                    // Génère un ID unique
                    String idrdv = "RDV" + System.currentTimeMillis();

                    RendezVous rdv = new RendezVous(idrdv, idmed.trim(), patient.getIdpat(), ts, "EN_ATTENTE");
                    RendezVousDAO rdvDAO = new RendezVousDAO();
                    rdvDAO.create(rdv);

                    request.setAttribute("success", "Rendez-vous réservé avec succès ! ID : " + idrdv);
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("error", "Erreur lors de la réservation : " + e.getMessage());
            }
        }

        // Recharge la liste des médecins
        MedecinDAO dao = new MedecinDAO();
        request.setAttribute("listeMedecins", dao.getAllMedecins());
        request.getRequestDispatcher("/WEB-INF/jsp/patient/prendreRdv.jsp")
               .forward(request, response);
    }
}