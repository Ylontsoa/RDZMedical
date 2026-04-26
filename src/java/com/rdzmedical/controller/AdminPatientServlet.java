package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.model.Patient;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/admin/patients")
public class AdminPatientServlet extends HttpServlet {

    private PatientDAO patientDAO;

    @Override
    public void init() throws ServletException {
        patientDAO = new PatientDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Vérification session + rôle ADMIN
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        Object user = session.getAttribute("user");
        String role = (String) session.getAttribute("role");

        if (user == null || !"ADMIN".equalsIgnoreCase(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        try {
            // Suppression d'un patient
            if ("delete".equals(action)) {
                deletePatient(request, response);
                return;
            }

            // Liste des patients
            List<Patient> patients = patientDAO.getAllPatients();
            request.setAttribute("patients", patients);

            // Messages après redirection (paramètres GET)
            String success = request.getParameter("success");
            String error   = request.getParameter("error");
            if (success != null && !success.isBlank()) {
                request.setAttribute("success", success);
            }
            if (error != null && !error.isBlank()) {
                request.setAttribute("error", error);
            }

            request.getRequestDispatcher("/WEB-INF/jsp/admin/patients.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Erreur lors du chargement des patients : " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/jsp/admin/patients.jsp")
                   .forward(request, response);
        }
    }

    private void deletePatient(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {
        try {
            String id = request.getParameter("id");
            if (id != null && !id.trim().isEmpty()) {
                patientDAO.deletePatient(id.trim());
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/patients?success=Patient+supprim%C3%A9+avec+succ%C3%A8s"
                );
            } else {
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin/patients?error=ID+patient+manquant"
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(
                request.getContextPath()
                + "/admin/patients?error=Erreur+lors+de+la+suppression"
            );
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}