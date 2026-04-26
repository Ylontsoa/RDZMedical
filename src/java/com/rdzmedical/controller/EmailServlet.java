package com.rdzmedical.controller;

import com.rdzmedical.dao.PatientDAO;
import com.rdzmedical.dao.RendezVousDAO;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.RendezVous;
import com.rdzmedical.model.User;

import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/email")
public class EmailServlet extends HttpServlet {

    public static final String SENDER_EMAIL    = "xuyate05@gmail.com";
    public static final String SENDER_PASSWORD = "ynvnhflbpermipil";

    // ── TEST ─────────────────────────────────────────────────────────────────
    public static void main(String[] args) {
        try {
            envoyerEmailHTML(
                "xuyate05@gmail.com",
                "Test DocCare",
                buildEmailHTML(
                    "Jean Dupont",
                    "Dr Martin",
                    "Cardiologie",
                    "2025-05-10 09:00",
                    "CONFIRME"
                )
            );
            System.out.println("✅ Email envoyé avec succès !");
        } catch (Exception e) {
            System.out.println("❌ Erreur : " + e.getMessage());
            e.printStackTrace();
        }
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
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String idrdv = request.getParameter("idrdv");
        if (idrdv == null || idrdv.trim().isEmpty()) {
            request.setAttribute("error", "Identifiant du rendez-vous manquant.");
            request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
            return;
        }

        try {
            RendezVousDAO dao = new RendezVousDAO();
            RendezVous rdv = dao.findById(idrdv.trim());

            if (rdv == null) {
                request.setAttribute("error", "Rendez-vous introuvable.");
                request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
                return;
            }

            PatientDAO patientDAO = new PatientDAO();
            Patient patient = patientDAO.getPatientById(rdv.getIdpat());

            if (patient == null || patient.getEmail() == null) {
                request.setAttribute("error", "Email du patient introuvable.");
                request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
                return;
            }

            String subject  = "Votre rendez-vous est confirme — DocCare";
            String htmlBody = buildEmailHTML(
                patient.getNomPat(),
                rdv.getNomMedecin(),
                rdv.getSpecialite(),
                rdv.getDateRdv().toString(),
                "CONFIRME"
            );

            envoyerEmailHTML(patient.getEmail(), subject, htmlBody);
            request.setAttribute("message",
                "Email envoyé avec succès à " + patient.getEmail());

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error",
                "Erreur lors de l'envoi de l'email : " + e.getMessage());
        }

        request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
    }

    // ── Envoi HTML ────────────────────────────────────────────────────────────
    public static void envoyerEmailHTML(String to, String subject, String htmlBody)
            throws MessagingException {

        Properties props = new Properties();
        props.put("mail.smtp.host",            "smtp.gmail.com");
        props.put("mail.smtp.port",            "587");
        props.put("mail.smtp.auth",            "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);

            // ✅ CORRECTION : utiliser InternetAddress(email, nom, charset)
            //    pour éviter UnsupportedEncodingException
            message.setFrom(
                new InternetAddress(SENDER_EMAIL, "DocCare", "UTF-8")
            );

            message.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse(to));
            message.setSubject(subject);
            message.setContent(htmlBody, "text/html; charset=UTF-8");
            Transport.send(message);

        } catch (UnsupportedEncodingException e) {
            // ✅ Fallback : si encodage échoue, envoyer sans nom affiché
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse(to));
            message.setSubject(subject);
            message.setContent(htmlBody, "text/html; charset=UTF-8");
            Transport.send(message);
        }
    }

    // ── Envoi texte brut — gardé pour compatibilité ───────────────────────────
    public static void envoyerEmail(String to, String subject, String body)
            throws MessagingException {

        Properties props = new Properties();
        props.put("mail.smtp.host",            "smtp.gmail.com");
        props.put("mail.smtp.port",            "587");
        props.put("mail.smtp.auth",            "true");
        props.put("mail.smtp.starttls.enable", "true");

        Session mailSession = Session.getInstance(props, new Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(SENDER_EMAIL, SENDER_PASSWORD);
            }
        });

        try {
            Message message = new MimeMessage(mailSession);
            // ✅ CORRECTION appliquée ici aussi
            message.setFrom(
                new InternetAddress(SENDER_EMAIL, "DocCare", "UTF-8")
            );
            message.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse(to));
            message.setSubject(subject);
            message.setText(body);
            Transport.send(message);

        } catch (UnsupportedEncodingException e) {
            Message message = new MimeMessage(mailSession);
            message.setFrom(new InternetAddress(SENDER_EMAIL));
            message.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse(to));
            message.setSubject(subject);
            message.setText(body);
            Transport.send(message);
        }
    }

    // ── Builder HTML de l'email ───────────────────────────────────────────────
    public static String buildEmailHTML(
            String nomPatient,
            String nomMedecin,
            String specialite,
            String dateRdv,
            String statut) {

        boolean isConfirme = "CONFIRME".equalsIgnoreCase(statut);

        String couleurPrincipale = isConfirme ? "#15803d" : "#dc2626";
        String couleurFond       = isConfirme ? "#f0fdf4" : "#fef2f2";
        String couleurBordure    = isConfirme ? "#86efac" : "#fecaca";
        String couleurBouton     = isConfirme ? "#16a34a" : "#dc2626";
        String emoji             = isConfirme ? "✅" : "❌";
        String titreStatut       = isConfirme ? "Rendez-vous Confirme" : "Rendez-vous Annule";
        String messageStatut     = isConfirme
            ? "Votre rendez-vous a ete <strong>confirme</strong> avec succes."
            : "Votre rendez-vous a ete <strong>annule</strong> par votre medecin.";
        String conseilStatut     = isConfirme
            ? "Veuillez vous presenter <strong>30 minutes avant</strong> " +
              "l'heure de votre consultation. Merci de prevoir vos documents medicaux."
            : "Vous pouvez reprendre un rendez-vous en vous connectant sur DocCare.";

        return
        "<!DOCTYPE html>" +
        "<html lang='fr'>" +
        "<head>" +
        "  <meta charset='UTF-8'>" +
        "  <meta name='viewport' content='width=device-width, initial-scale=1.0'>" +
        "  <title>DocCare — " + titreStatut + "</title>" +
        "</head>" +
        "<body style='" +
        "  margin:0; padding:0;" +
        "  background-color:#f1f5f9;" +
        "  font-family:Arial, sans-serif;'>" +

        // ── Wrapper ──────────────────────────────────────────────────────────
        "<table width='100%' cellpadding='0' cellspacing='0'" +
        "  style='background:#f1f5f9; padding:40px 0;'>" +
        "<tr><td align='center'>" +
        "<table width='600' cellpadding='0' cellspacing='0'" +
        "  style='max-width:600px; width:100%;'>" +

        // ── Header ───────────────────────────────────────────────────────────
        "<tr><td style='" +
        "  background:linear-gradient(135deg,#450a0a 0%,#7f1d1d 50%,#991b1b 100%);" +
        "  border-radius:16px 16px 0 0;" +
        "  padding:40px 40px 30px 40px;" +
        "  text-align:center;'>" +
        "  <div style='font-size:48px; margin-bottom:12px;'>&#127973;</div>" +
        "  <h1 style='" +
        "    color:#ffffff; font-size:28px; font-weight:800;" +
        "    margin:0 0 6px 0; letter-spacing:-0.5px;'>DocCare</h1>" +
        "  <p style='" +
        "    color:#fca5a5; font-size:13px; margin:0;" +
        "    letter-spacing:2px; text-transform:uppercase;'>" +
        "    Plateforme de Rendez-vous Medicaux</p>" +
        "</td></tr>" +

        // ── Badge statut ─────────────────────────────────────────────────────
        "<tr><td style='background:#ffffff; padding:0 40px;'>" +
        "  <div style='" +
        "    background:" + couleurFond + ";" +
        "    border:2px solid " + couleurBordure + ";" +
        "    border-radius:12px; padding:20px 24px;" +
        "    margin:28px 0 0 0; text-align:center;'>" +
        "    <span style='font-size:36px;'>" + emoji + "</span>" +
        "    <h2 style='" +
        "      color:" + couleurPrincipale + ";" +
        "      font-size:20px; font-weight:800;" +
        "      margin:8px 0 4px 0;'>" + titreStatut + "</h2>" +
        "    <p style='color:#64748b; font-size:14px; margin:0;'>" +
        messageStatut + "</p>" +
        "  </div>" +
        "</td></tr>" +

        // ── Salutation ───────────────────────────────────────────────────────
        "<tr><td style='background:#ffffff; padding:24px 40px 0 40px;'>" +
        "  <p style='color:#1e293b; font-size:16px; margin:0;'>" +
        "    Bonjour <strong>" + nomPatient + "</strong>,</p>" +
        "  <p style='color:#64748b; font-size:14px; margin:8px 0 0 0; line-height:1.6;'>" +
        "    Voici les details de votre rendez-vous :</p>" +
        "</td></tr>" +

        // ── Carte détails RDV ─────────────────────────────────────────────────
        "<tr><td style='background:#ffffff; padding:20px 40px;'>" +
        "  <table width='100%' cellpadding='0' cellspacing='0' style='" +
        "    background:#f8fafc; border:1px solid #e2e8f0;" +
        "    border-radius:12px; overflow:hidden;'>" +

        // Médecin
        "  <tr><td style='padding:16px 20px; border-bottom:1px solid #e2e8f0;'>" +
        "    <table width='100%' cellpadding='0' cellspacing='0'><tr>" +
        "      <td style='width:40px;'>" +
        "        <div style='width:36px;height:36px;border-radius:8px;" +
        "          background:#fee2e2;text-align:center;line-height:36px;" +
        "          font-size:18px;'>&#128104;&#8205;&#9877;&#65039;</div>" +
        "      </td>" +
        "      <td style='padding-left:12px;'>" +
        "        <div style='font-size:11px;color:#94a3b8;font-weight:700;" +
        "          text-transform:uppercase;letter-spacing:0.05em;'>Medecin</div>" +
        "        <div style='font-size:15px;color:#1e293b;font-weight:700;" +
        "          margin-top:2px;'>Dr " + nomMedecin + "</div>" +
        "      </td>" +
        "    </tr></table>" +
        "  </td></tr>" +

        // Spécialité
        "  <tr><td style='padding:16px 20px; border-bottom:1px solid #e2e8f0;'>" +
        "    <table width='100%' cellpadding='0' cellspacing='0'><tr>" +
        "      <td style='width:40px;'>" +
        "        <div style='width:36px;height:36px;border-radius:8px;" +
        "          background:#ede9fe;text-align:center;line-height:36px;" +
        "          font-size:18px;'>&#129690;</div>" +
        "      </td>" +
        "      <td style='padding-left:12px;'>" +
        "        <div style='font-size:11px;color:#94a3b8;font-weight:700;" +
        "          text-transform:uppercase;letter-spacing:0.05em;'>Specialite</div>" +
        "        <div style='font-size:15px;color:#1e293b;font-weight:700;" +
        "          margin-top:2px;'>" + specialite + "</div>" +
        "      </td>" +
        "    </tr></table>" +
        "  </td></tr>" +

        // Date
        "  <tr><td style='padding:16px 20px;'>" +
        "    <table width='100%' cellpadding='0' cellspacing='0'><tr>" +
        "      <td style='width:40px;'>" +
        "        <div style='width:36px;height:36px;border-radius:8px;" +
        "          background:#dbeafe;text-align:center;line-height:36px;" +
        "          font-size:18px;'>&#128197;</div>" +
        "      </td>" +
        "      <td style='padding-left:12px;'>" +
        "        <div style='font-size:11px;color:#94a3b8;font-weight:700;" +
        "          text-transform:uppercase;letter-spacing:0.05em;'>Date &amp; Heure</div>" +
        "        <div style='font-size:15px;color:#1e293b;font-weight:700;" +
        "          margin-top:2px;'>" + dateRdv + "</div>" +
        "      </td>" +
        "    </tr></table>" +
        "  </td></tr>" +

        "  </table>" +
        "</td></tr>" +

        // ── Conseil ──────────────────────────────────────────────────────────
        "<tr><td style='background:#ffffff; padding:0 40px 16px 40px;'>" +
        "  <div style='" +
        "    background:#fffbeb; border-left:4px solid #f59e0b;" +
        "    border-radius:0 8px 8px 0; padding:14px 18px; margin-top:4px;'>" +
        "    <p style='color:#92400e;font-size:13px;margin:0 0 4px 0;" +
        "      font-weight:800;'>&#9200; Rappel important</p>" +
        "    <p style='color:#92400e;font-size:13px;margin:0;line-height:1.6;'>" +
        "      " + conseilStatut + "</p>" +
        "  </div>" +
        "</td></tr>" +

        // ── Bloc 30 min bleu (confirmation uniquement) ────────────────────────
        (isConfirme ?
        "<tr><td style='background:#ffffff; padding:0 40px 20px 40px;'>" +
        "  <div style='background:#eff6ff;border:1.5px solid #bfdbfe;" +
        "    border-radius:12px;padding:16px 20px;'>" +
        "    <table width='100%' cellpadding='0' cellspacing='0'><tr>" +
        "      <td style='width:44px;vertical-align:middle;'>" +
        "        <div style='width:40px;height:40px;border-radius:10px;" +
        "          background:#dbeafe;text-align:center;line-height:40px;" +
        "          font-size:22px;'>&#9200;</div>" +
        "      </td>" +
        "      <td style='padding-left:14px;vertical-align:middle;'>" +
        "        <div style='font-size:13px;font-weight:800;color:#1d4ed8;" +
        "          margin-bottom:3px;'>Arrivee recommandee</div>" +
        "        <div style='font-size:13px;color:#1e40af;line-height:1.5;'>" +
        "          Presentez-vous <strong>30 minutes avant</strong> votre consultation " +
        "          afin de completer votre dossier et eviter toute attente prolongee." +
        "        </div>" +
        "      </td>" +
        "    </tr></table>" +
        "  </div>" +
        "</td></tr>"
        : "") +

        // ── Bouton ───────────────────────────────────────────────────────────
        "<tr><td style='background:#ffffff;padding:0 40px 32px 40px;" +
        "  text-align:center;'>" +
        "  <a href='http://localhost:8080' style='" +
        "    display:inline-block;background:" + couleurBouton + ";" +
        "    color:#ffffff;font-size:14px;font-weight:700;" +
        "    text-decoration:none;padding:14px 36px;" +
        "    border-radius:10px;letter-spacing:0.03em;'>" +
        "    Acceder a DocCare &#8594;" +
        "  </a>" +
        "</td></tr>" +

        // ── Divider ──────────────────────────────────────────────────────────
        "<tr><td style='background:#ffffff;padding:0 40px;'>" +
        "  <hr style='border:none;border-top:1px solid #f1f5f9;margin:0;'>" +
        "</td></tr>" +

        // ── Footer ───────────────────────────────────────────────────────────
        "<tr><td style='" +
        "  background:#ffffff;border-radius:0 0 16px 16px;" +
        "  padding:24px 40px 32px 40px;text-align:center;'>" +
        "  <p style='color:#94a3b8;font-size:12px;margin:0 0 6px 0;'>" +
        "    &copy; 2025 <strong style='color:#7f1d1d;'>DocCare</strong>" +
        "    &mdash; Plateforme de Rendez-vous Medicaux</p>" +
        "  <p style='color:#cbd5e1;font-size:11px;margin:0;'>" +
        "    Cet email a ete envoye automatiquement," +
        "    merci de ne pas y repondre.</p>" +
        "</td></tr>" +

        "</table>" +
        "</td></tr>" +
        "</table>" +
        "</body></html>";
    }
}