package com.rdzmedical.controller;

import com.rdzmedical.dao.UserDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String id       = req.getParameter("id")       != null ? req.getParameter("id").trim()       : "";
        String nom      = req.getParameter("nom")      != null ? req.getParameter("nom").trim()      : "";
        String email    = req.getParameter("email")    != null ? req.getParameter("email").trim()    : "";
        String password = req.getParameter("password") != null ? req.getParameter("password").trim() : "";
        String confirm  = req.getParameter("confirmPassword") != null
                          ? req.getParameter("confirmPassword").trim() : "";
        String role     = req.getParameter("role") != null
                          ? req.getParameter("role").toUpperCase() : "PATIENT";

        // Validation
        if (id.isEmpty() || nom.isEmpty() || email.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Tous les champs obligatoires doivent être remplis.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (!password.equals(confirm)) {
            req.setAttribute("error", "Les mots de passe ne correspondent pas.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }
        if (password.length() < 6) {
            req.setAttribute("error", "Le mot de passe doit contenir au moins 6 caractères.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        try {
            UserDAO dao = new UserDAO();

            if (dao.idExists(id)) {
                req.setAttribute("error", "Cet identifiant est déjà utilisé.");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                return;
            }
            if (dao.emailExists(email)) {
                req.setAttribute("error", "Cette adresse email est déjà utilisée.");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                return;
            }

            User user = new User(id, nom, email, password, role);

            if ("PATIENT".equals(role)) {
                String dateStr = req.getParameter("datenais");
                Date dateNais  = (dateStr != null && !dateStr.isEmpty())
                                  ? Date.valueOf(dateStr) : null;
                Patient patient = new Patient(id, id, nom, email, dateNais);
                dao.registerPatient(user, patient);

            } else if ("MEDECIN".equals(role)) {
                String specialite  = req.getParameter("specialite")   != null ? req.getParameter("specialite")   : "";
                String lieuStr     = req.getParameter("lieu")         != null ? req.getParameter("lieu").trim()  : "";
                String tauxStr     = req.getParameter("taux_horaire") != null ? req.getParameter("taux_horaire") : "0";
                int tauxHoraire = 0;
                try { tauxHoraire = Integer.parseInt(tauxStr); } catch (NumberFormatException ignored) {}

                if (specialite.isEmpty()) {
                    req.setAttribute("error", "Veuillez choisir une spécialité.");
                    req.getRequestDispatcher("/register.jsp").forward(req, resp);
                    return;
                }
                Medecin medecin = new Medecin(id, id, nom, email, specialite, tauxHoraire, lieuStr);
                dao.registerMedecin(user, medecin);
            }

            // ✅ Redirection vers login avec message succès
            String roleParam = "MEDECIN".equals(role) ? "medecin" : "patient";
            resp.sendRedirect(req.getContextPath()
                + "/login.jsp?success=1&role=" + roleParam);

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Erreur serveur : " + e.getMessage());
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}