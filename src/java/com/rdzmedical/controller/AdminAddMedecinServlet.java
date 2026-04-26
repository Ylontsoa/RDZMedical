package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.dao.UserDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/admin/add-medecin")
public class AdminAddMedecinServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User user = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");
        if (user == null || !"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        request.getRequestDispatcher("/WEB-INF/jsp/admin/add-medecin.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
        User currentUser = (User) session.getAttribute("user");
        String role = (String) session.getAttribute("role");
        if (currentUser == null || !"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
        }

        String idmed       = request.getParameter("idmed");
        String nommed      = request.getParameter("nommed");
        String email       = request.getParameter("email");
        String password    = request.getParameter("password");
        String specialite  = request.getParameter("specialite");
        String tauxStr     = request.getParameter("tauxHoraire");
        String lieu        = request.getParameter("lieu");

        if (idmed==null||idmed.isBlank()||nommed==null||nommed.isBlank()
                ||email==null||email.isBlank()||password==null||password.isBlank()
                ||specialite==null||specialite.isBlank()) {
            request.setAttribute("error", "Tous les champs obligatoires doivent être remplis.");
            doGet(request, response);
            return;
        }

        try {
            // 1. Créer le USER
            UserDAO userDAO = new UserDAO();
            String newUserId = userDAO.insertMedecinUser(nommed.trim(), email.trim(), password.trim());

            // 2. Créer le MEDECIN
            Medecin m = new Medecin();
            m.setIdmed(idmed.trim());
            m.setIdUser(newUserId);
            m.setSpecialite(specialite.trim());
            m.setTauxHoraire(tauxStr!=null&&!tauxStr.isBlank()?Integer.parseInt(tauxStr):0);
            m.setLieu(lieu!=null?lieu.trim():"");

            MedecinDAO dao = new MedecinDAO();
            dao.insertMedecin(m);

            request.setAttribute("success", "Médecin Dr. " + nommed + " ajouté avec succès !");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de l'ajout : " + e.getMessage());
        }

        doGet(request, response);
    }
}