<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<RendezVous> listeRdv = (List<RendezVous>) request.getAttribute("listeRdv");
    if (listeRdv == null) listeRdv = new java.util.ArrayList<>();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mes Rendez-vous — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero {
            background: linear-gradient(135deg, #1e3a5f 0%, #1d4ed8 50%, #2563eb 100%);
            border-radius: 24px; position: relative; overflow: hidden;
        }
        .hero::before {
            content: ''; position: absolute; inset: 0;
            background: radial-gradient(ellipse at 75% 50%, rgba(147,197,253,.2) 0%, transparent 60%);
        }
        .rdv-row { transition: all .2s; }
        .rdv-row:hover { background: #f8fafc; }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
        @keyframes fadeUp {
            from { opacity:0; transform:translateY(12px) }
            to   { opacity:1; transform:translateY(0) }
        }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay:.1s }
        .badge {
            display: inline-flex; align-items: center; gap: 4px;
            font-size: 11px; font-weight: 700; padding: 3px 10px; border-radius: 999px;
        }
        .badge-attente  { background:#fef3c7; color:#92400e; }
        .badge-confirme { background:#d1fae5; color:#065f46; }
        .badge-annule   { background:#fee2e2; color:#991b1b; }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- Header -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-calendar-check text-blue-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        Espace Patient
                    </div>
                    <h1 class="text-lg font-bold text-slate-800">Mes Rendez-vous</h1>
                </div>
            </div>
            <span class="bg-blue-50 text-blue-700 text-xs font-bold px-4 py-2
                         rounded-full border border-blue-100">
                <i class="fas fa-list mr-1"></i><%= listeRdv.size() %> rendez-vous
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-blue-200 text-sm font-medium mb-1">Suivi médical</p>
                    <h2 class="display text-3xl font-semibold mb-2">Mes Rendez-vous</h2>
                    <p class="text-blue-200 text-sm">
                        Consultez l'historique et l'état de vos rendez-vous médicaux.
                    </p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(147,197,253,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- Table -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">

                <% if (listeRdv.isEmpty()) { %>
                <div class="text-center py-20">
                    <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center
                                justify-center mx-auto mb-3">
                        <i class="fas fa-calendar-xmark text-2xl text-slate-200"></i>
                    </div>
                    <p class="text-sm font-bold text-slate-400">Aucun rendez-vous trouvé</p>
                    <a href="<%= request.getContextPath() %>/searchMedecin"
                       class="inline-block mt-4 text-xs font-bold px-5 py-2.5 rounded-xl
                              bg-blue-600 text-white hover:bg-blue-700 transition-all">
                        <i class="fas fa-plus mr-1"></i>Prendre un RDV
                    </a>
                </div>
                <% } else { %>
                <div class="overflow-x-auto">
                    <table class="w-full text-sm">
                        <thead class="bg-slate-50 border-b border-slate-100">
                            <tr>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    ID RDV
                                </th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Médecin
                                </th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Spécialité
                                </th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Date
                                </th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">
                                    Statut
                                </th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-50">
                        <%
                            for (RendezVous rdv : listeRdv) {
                                String statut = rdv.getStatut() != null ? rdv.getStatut() : "EN_ATTENTE";
                                String badgeClass = "badge-attente";
                                String icon = "fa-clock";
                                if ("CONFIRME".equals(statut)) { badgeClass = "badge-confirme"; icon = "fa-check"; }
                                else if ("ANNULE".equals(statut)) { badgeClass = "badge-annule"; icon = "fa-xmark"; }
                        %>
                            <tr class="rdv-row">
                                <td class="px-6 py-4 font-bold text-slate-700">
                                    #<%= rdv.getIdrdv() %>
                                </td>
                                <td class="px-6 py-4">
                                    <div class="flex items-center gap-3">
                                        <div class="w-8 h-8 rounded-xl bg-blue-50 flex items-center
                                                    justify-center text-blue-600 font-bold text-sm flex-shrink-0">
                                            <%= rdv.getNomMedecin() != null
                                                ? rdv.getNomMedecin().substring(0,1).toUpperCase()
                                                : "?" %>
                                        </div>
                                        <span class="font-semibold text-slate-800">
                                            Dr. <%= rdv.getNomMedecin() != null
                                                    ? rdv.getNomMedecin()
                                                    : rdv.getIdmed() %>
                                        </span>
                                    </div>
                                </td>
                                <td class="px-6 py-4 text-slate-500">
                                    <%= rdv.getSpecialite() != null ? rdv.getSpecialite() : "—" %>
                                </td>
                                <td class="px-6 py-4 text-slate-600">
                                    <i class="fas fa-calendar-day text-slate-300 mr-1"></i>
                                    <%= rdv.getDateRdv() %>
                                </td>
                                <td class="px-6 py-4">
                                    <span class="badge <%= badgeClass %>">
                                        <i class="fas <%= icon %>"></i>
                                        <%= statut %>
                                    </span>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
                <% } %>
            </div>

            <!-- Bouton nouveau RDV -->
            <% if (!listeRdv.isEmpty()) { %>
            <div class="mt-5 fade-up d1">
                <a href="<%= request.getContextPath() %>/searchMedecin"
                   class="inline-flex items-center gap-2 text-sm font-bold px-6 py-3 rounded-xl
                          bg-blue-600 text-white hover:bg-blue-700 transition-all
                          shadow-lg shadow-blue-500/20">
                    <i class="fas fa-calendar-plus"></i>Prendre un nouveau RDV
                </a>
            </div>
            <% } %>

        </div>
    </div>
</div>
</body>
</html>