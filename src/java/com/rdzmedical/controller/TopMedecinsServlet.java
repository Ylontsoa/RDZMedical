package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.User;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/topMedecins")
public class TopMedecinsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<Object[]> top5 = dao.getTop5Medecins();
            req.setAttribute("top5", top5);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("top5", new java.util.ArrayList<>());
        }

        // ✅ CORRIGÉ : topMedecins.jsp et non top-medecins.jsp
        req.getRequestDispatcher("/WEB-INF/jsp/patient/topMedecins.jsp")
           .forward(req, resp);
    }
}