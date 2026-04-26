package com.rdzmedical.controller;

import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/mesRdv")
public class MesRdvServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String idUser = user.getId(); // adapte selon ton getter

        try {
            RendezVousDAO dao = new RendezVousDAO();
            List<RendezVous> listeRdv = dao.getUpcomingRdvByPatient(idUser);
            req.setAttribute("listeRdv", listeRdv);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("listeRdv", new java.util.ArrayList<>());
        }

        req.getRequestDispatcher("/WEB-INF/jsp/patient/mesRdv.jsp")
           .forward(req, resp);
    }
}