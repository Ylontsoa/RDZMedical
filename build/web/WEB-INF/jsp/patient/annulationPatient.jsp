<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<RendezVous> mesRdv = (List<RendezVous>) request.getAttribute("mesRdv");
    if (mesRdv == null) mesRdv = new java.util.ArrayList<>();
    String successAnnulation = (String) request.getAttribute("successAnnulation");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Annuler un RDV — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #7f1d1d 0%, #991b1b 50%, #dc2626 100%);
                border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0;
                        background: radial-gradient(ellipse at 75% 50%, rgba(252,165,165,.2) 0%, transparent 60%); }
        .rdv-row { transition: all .2s; }
        .rdv-row:hover { background: #fef2f2; }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
        @keyframes fadeUp { from { opacity:0; transform:translateY(12px) } to { opacity:1; transform:translateY(0) } }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay:.1s }
        .badge { display: inline-flex; align-items: center; gap: 4px;
                 font-size: 11px; font-weight: 700; padding: 3px 10px; border-radius: 999px; }
        .badge-attente  { background:#fef3c7; color:#92400e; }
        .badge-confirme { background:#d1fae5; color:#065f46; }
        .badge-annule   { background:#fee2e2; color:#991b1b; }
        /* Toast notification */
        .toast { position: fixed; top: 24px; right: 24px; z-index: 9999;
                 display: flex; align-items: center; gap: 12px;
                 background: #fff; border: 1.5px solid #d1fae5;
                 border-left: 5px solid #10b981;
                 padding: 16px 20px; border-radius: 16px;
                 box-shadow: 0 10px 40px rgba(0,0,0,.12);
                 animation: slideIn .4s ease both; }
        @keyframes slideIn { from { opacity:0; transform:translateX(60px) } to { opacity:1; transform:translateX(0) } }
        @keyframes slideOut { from { opacity:1; transform:translateX(0) } to { opacity:0; transform:translateX(60px) } }
        .toast.hiding { animation: slideOut .4s ease both; }
    </style>
</head>
<body class="min-h-screen">

<!-- TOAST MESSAGE -->
<% if (successAnnulation != null) { %>
<div class="toast" id="toast">
    <div class="w-9 h-9 rounded-xl bg-emerald-50 flex items-center justify-center flex-shrink-0">
        <i class="fas fa-check-circle text-emerald-500 text-lg"></i>
    </div>
    <div>
        <div class="font-bold text-slate-800 text-sm">Annulation réussie</div>
        <div class="text-slate-500 text-xs mt-0.5"><%= successAnnulation %></div>
    </div>
    <button onclick="closeToast()"
            class="ml-4 text-slate-400 hover:text-slate-600 transition-colors">
        <i class="fas fa-times text-xs"></i>
    </button>
</div>
<script>
    // Ferme automatiquement après 4 secondes
    setTimeout(() => closeToast(), 4000);
    function closeToast() {
        const t = document.getElementById('toast');
        if (t) { t.classList.add('hiding'); setTimeout(() => t.remove(), 400); }
    }
</script>
<% } %>

<div class="flex min-h-screen">
    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-red-50 flex items-center justify-center">
                    <i class="fas fa-calendar-times text-red-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Espace Patient</div>
                    <h1 class="text-lg font-bold text-slate-800">Annuler un rendez-vous</h1>
                </div>
            </div>
            <span class="bg-red-50 text-red-600 text-xs font-bold px-4 py-2 rounded-full border border-red-100">
                <i class="fas fa-calendar-xmark mr-1"></i><%= mesRdv.size() %> RDV
            </span>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-red-200 text-sm font-medium mb-1">Gestion des RDV</p>
                    <h2 class="display text-3xl font-semibold mb-2">Annuler un rendez-vous</h2>
                    <p class="text-red-200 text-sm">Sélectionnez le rendez-vous que vous souhaitez annuler.</p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(252,165,165,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">
                <% if (mesRdv.isEmpty()) { %>
                <div class="text-center py-20">
                    <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                        <i class="fas fa-calendar-check text-2xl text-slate-200"></i>
                    </div>
                    <p class="text-sm font-bold text-slate-400">Aucun rendez-vous à annuler</p>
                </div>
                <% } else { %>
                <div class="overflow-x-auto">
                    <table class="w-full text-sm">
                        <thead class="bg-slate-50 border-b border-slate-100">
                            <tr>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">ID RDV</th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Médecin</th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Spécialité</th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Date</th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Statut</th>
                                <th class="px-6 py-4 text-left text-xs font-bold text-slate-500 uppercase tracking-wider">Action</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-50">
                        <%
                            for (RendezVous r : mesRdv) {
                                String statut = r.getStatut() != null ? r.getStatut() : "EN_ATTENTE";
                                boolean annule = "ANNULE".equals(statut);
                                String badgeClass = "badge-attente";
                                String icon = "fa-clock";
                                if ("CONFIRME".equals(statut)) { badgeClass = "badge-confirme"; icon = "fa-check"; }
                                else if (annule)               { badgeClass = "badge-annule";   icon = "fa-xmark"; }
                        %>
                            <tr class="rdv-row">
                                <td class="px-6 py-4 font-bold text-slate-700">#<%= r.getIdrdv() %></td>
                                <td class="px-6 py-4">
                                    <div class="flex items-center gap-3">
                                        <div class="w-8 h-8 rounded-xl bg-red-50 flex items-center justify-center text-red-500 font-bold text-sm flex-shrink-0">
                                            <%= r.getNomMedecin() != null ? r.getNomMedecin().substring(0,1).toUpperCase() : "?" %>
                                        </div>
                                        <span class="font-semibold text-slate-800">
                                            Dr. <%= r.getNomMedecin() != null ? r.getNomMedecin() : r.getIdmed() %>
                                        </span>
                                    </div>
                                </td>
                                <td class="px-6 py-4 text-slate-500"><%= r.getSpecialite() != null ? r.getSpecialite() : "—" %></td>
                                <td class="px-6 py-4 text-slate-600">
                                    <i class="fas fa-calendar-day text-slate-300 mr-1"></i><%= r.getDateRdv() %>
                                </td>
                                <td class="px-6 py-4">
                                    <span class="badge <%= badgeClass %>">
                                        <i class="fas <%= icon %>"></i><%= statut %>
                                    </span>
                                </td>
                                <td class="px-6 py-4">
                                    <% if (!annule) { %>
                                    <form action="<%= request.getContextPath() %>/annulationPatient"
                                          method="post"
                                          onsubmit="return confirm('Confirmer l\'annulation de ce RDV ?')">
                                        <input type="hidden" name="id" value="<%= r.getIdrdv() %>">
                                        <button type="submit"
                                                class="inline-flex items-center gap-2 text-xs font-bold
                                                       px-4 py-2 rounded-xl bg-red-600 text-white
                                                       hover:bg-red-700 transition-all">
                                            <i class="fas fa-times-circle"></i>Annuler
                                        </button>
                                    </form>
                                    <% } else { %>
                                    <span class="text-xs text-slate-400 font-semibold">Déjà annulé</span>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                    </table>
                </div>
                <% } %>
            </div>

        </div>
    </div>
</div>
</body>
</html>