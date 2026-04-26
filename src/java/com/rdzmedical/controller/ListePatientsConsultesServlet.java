package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.User;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/listePatientsConsultes")
public class ListePatientsConsultesServlet extends HttpServlet {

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
            PatientDAO dao = new PatientDAO();
            String idUser = String.valueOf(user.getId());
            List<Patient> listePatients = dao.getPatientsByMedecin(idUser);
            request.setAttribute("listePatients", listePatients);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Impossible de charger la liste des patients.");
            request.setAttribute("listePatients", new ArrayList<>());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/medecin/mes-patients.jsp")
               .forward(request, response);
    }
}