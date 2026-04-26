<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.Medecin"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"PATIENT".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<Medecin> listeMedecins = (List<Medecin>) request.getAttribute("listeMedecins");
    if (listeMedecins == null) listeMedecins = new java.util.ArrayList<>();
    String preselectedMed = request.getParameter("idmed");
    String error   = (String) request.getAttribute("error");
    String success  = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prendre un RDV — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #064e3b 0%, #065f46 50%, #059669 100%);
                border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0;
                        background: radial-gradient(ellipse at 75% 50%, rgba(167,243,208,.2) 0%, transparent 60%); }
        .form-label { font-size: 13px; font-weight: 600; color: #374151; margin-bottom: 6px; display: block; }
        .form-input, .form-select {
            width: 100%; padding: 12px 16px; border: 1.5px solid #e2e8f0; border-radius: 12px;
            font-size: 14px; color: #0f172a; background: #fff; outline: none;
            transition: all .2s; font-family: 'DM Sans', sans-serif; }
        .form-input:focus, .form-select:focus {
            border-color: #059669; box-shadow: 0 0 0 3px rgba(5,150,105,.1); }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
        @keyframes fadeUp { from { opacity:0; transform:translateY(12px) } to { opacity:1; transform:translateY(0) } }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay:.1s }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-emerald-50 flex items-center justify-center">
                    <i class="fas fa-calendar-plus text-emerald-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        Espace Patient
                    </div>
                    <h1 class="text-lg font-bold text-slate-800">Prendre un rendez-vous</h1>
                </div>
            </div>
            <span class="bg-emerald-50 text-emerald-700 text-xs font-bold px-4 py-2
                         rounded-full border border-emerald-100">
                <i class="fas fa-user mr-1"></i>Patient
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-emerald-200 text-sm font-medium mb-1">Consultation médicale</p>
                    <h2 class="display text-3xl font-semibold mb-2">Réserver une consultation</h2>
                    <p class="text-emerald-200 text-sm">Choisissez votre médecin et la date souhaitée.</p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(167,243,208,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- Messages -->
            <% if (error != null) { %>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700
                        px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i> <%= error %>
            </div>
            <% } %>
            <% if (success != null) { %>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700
                        px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i> <%= success %>
            </div>
            <% } %>

            <!-- Formulaire -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm p-8 max-w-2xl fade-up d1">
                <h3 class="font-bold text-slate-800 text-lg mb-6 flex items-center gap-2">
                    <i class="fas fa-calendar-plus text-emerald-500"></i>
                    Formulaire de réservation
                </h3>

                <form action="<%= request.getContextPath() %>/prendreRdv" method="post" class="space-y-5">

                    <!-- Médecin -->
                    <div>
                        <label class="form-label">Choisir un médecin</label>
                        <select name="idmed" required class="form-select">
                            <option value="">— Sélectionner un médecin —</option>
                            <% for (Medecin med : listeMedecins) { %>
                            <option value="<%= med.getIdmed() %>"
                                <%= (preselectedMed != null && preselectedMed.equals(med.getIdmed()))
                                    ? "selected" : "" %>>
                                Dr. <%= med.getNommed() %> — <%= med.getSpecialite() %>
                                (<%= med.getTauxHoraire() %> Ar)
                            </option>
                            <% } %>
                        </select>
                    </div>

                    <!-- Date -->
                    <div>
                        <label class="form-label">Date et heure souhaitées</label>
                        <input type="datetime-local" name="dateRdv" required class="form-input"
                               min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm")
                                           .format(new java.util.Date()) %>">
                    </div>

                    <!-- Bouton -->
                    <div class="pt-2">
                        <button type="submit"
                                class="w-full py-3.5 rounded-xl font-bold text-sm text-white
                                       bg-gradient-to-r from-emerald-600 to-green-600
                                       hover:from-emerald-700 hover:to-green-700
                                       transition-all shadow-lg shadow-emerald-500/25">
                            <i class="fas fa-calendar-check mr-2"></i>Confirmer le rendez-vous
                        </button>
                    </div>
                </form>
            </div>

        </div>
    </div>
</div>
</body>
</html>