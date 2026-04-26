package com.rdzmedical.controller;

import com.rdzmedical.dao.MedecinDAO;
import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.User;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/disponibilites")
public class DisponibilitesServlet extends HttpServlet {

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
            MedecinDAO dao = new MedecinDAO();
            Medecin medecin = dao.getMedecinByUserId(String.valueOf(user.getId()));
            request.setAttribute("medecin", medecin);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger vos informations.");
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/disponibilites.jsp")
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

        String idmed      = request.getParameter("idmed");
        String jour       = request.getParameter("jour");
        String heureDebut = request.getParameter("heureDebut");
        String heureFin   = request.getParameter("heureFin");

        if (idmed == null || idmed.trim().isEmpty()
                || jour == null || jour.trim().isEmpty()
                || heureDebut == null || heureDebut.trim().isEmpty()
                || heureFin == null || heureFin.trim().isEmpty()) {
            request.setAttribute("error", "Tous les champs sont obligatoires.");
            doGet(request, response);
            return;
        }

        try {
            MedecinDAO dao = new MedecinDAO();
            dao.ajouterDisponibilite(idmed.trim(), jour.trim(),
                                     heureDebut.trim(), heureFin.trim());
            request.setAttribute("success", "Créneau enregistré avec succès !");
            Medecin medecin = dao.getMedecinByUserId(String.valueOf(user.getId()));
            request.setAttribute("medecin", medecin);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors de l'enregistrement : " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/disponibilites.jsp")
               .forward(request, response);
    }
}