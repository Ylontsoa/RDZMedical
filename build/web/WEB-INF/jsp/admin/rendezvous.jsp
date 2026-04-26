<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<RendezVous> rendezvous = (List<RendezVous>) request.getAttribute("rendezvous");
    String success = (String) request.getAttribute("success");
    String error   = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion Rendez-vous — DocCare Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        *{font-family:'DM Sans',sans-serif;box-sizing:border-box;}
        body{background:#f0f4f8;}
        .display{font-family:'Playfair Display',serif;}
        .sidebar-gradient{background:linear-gradient(180deg,#0f172a 0%,#1e293b 100%);}
        .nav-link{transition:all .2s;}.nav-link:hover .icon-box{transform:scale(1.08);}
        ::-webkit-scrollbar{width:3px;}::-webkit-scrollbar-thumb{background:#334155;border-radius:4px;}

        .hero{background:linear-gradient(135deg,#4c1d95 0%,#6d28d9 50%,#7c3aed 100%);
              border-radius:24px;position:relative;overflow:hidden;}
        .hero::before{content:'';position:absolute;inset:0;
                      background:radial-gradient(ellipse at 75% 50%,rgba(196,181,253,.2) 0%,transparent 60%);}

        .rdv-table{width:100%;border-collapse:separate;border-spacing:0;}
        .rdv-table thead th{background:#f8fafc;font-size:10px;font-weight:700;
                            letter-spacing:.07em;text-transform:uppercase;color:#94a3b8;
                            padding:14px 22px;text-align:left;}
        .rdv-table tbody tr{border-bottom:1px solid #f1f5f9;transition:background .15s;}
        .rdv-table tbody tr:hover{background:#faf5ff;}
        .rdv-table tbody td{padding:15px 22px;}

        .pill{display:inline-flex;align-items:center;gap:5px;font-size:11px;
              font-weight:700;padding:4px 12px;border-radius:999px;}
        .pill-green{background:#d1fae5;color:#065f46;}
        .pill-red  {background:#fee2e2;color:#991b1b;}
        .pill-amber{background:#fef3c7;color:#92400e;}

        .search-input{padding:10px 16px 10px 42px;border:1.5px solid #e2e8f0;
                      border-radius:12px;font-size:14px;color:#0f172a;background:#fff;
                      outline:none;transition:all .2s;font-family:'DM Sans',sans-serif;width:260px;}
        .search-input:focus{border-color:#7c3aed;box-shadow:0 0 0 3px rgba(124,58,237,.1);}
        .search-wrap{position:relative;}
        .search-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);
                     color:#94a3b8;font-size:13px;}

        .filter-btn{font-size:12px;font-weight:600;padding:7px 14px;border-radius:10px;
                    border:1.5px solid #e2e8f0;background:#fff;color:#64748b;
                    cursor:pointer;transition:all .2s;font-family:'DM Sans',sans-serif;}
        .filter-btn.f-active{border-color:#7c3aed;color:#7c3aed;background:#f5f3ff;}
        .filter-btn.f-green {border-color:#059669;color:#059669;background:#ecfdf5;}
        .filter-btn.f-red   {border-color:#dc2626;color:#dc2626;background:#fef2f2;}
        .filter-btn.f-amber {border-color:#d97706;color:#d97706;background:#fffbeb;}

        @keyframes fadeUp{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
        .fade-up{animation:fadeUp .45s ease both;}
        .d1{animation-delay:.1s}.d2{animation-delay:.2s}
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%-- CORRECTION CLEF : chemin absolu vers nav.jsp --%>
    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- HEADER -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-violet-50 flex items-center justify-center">
                    <i class="fas fa-calendar-alt text-violet-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Administration</div>
                    <h1 class="text-lg font-bold text-slate-800">Gestion des rendez-vous</h1>
                </div>
            </div>
            <span class="bg-violet-50 text-violet-700 text-xs font-bold px-4 py-2 rounded-full border border-violet-100">
                <i class="fas fa-shield-halved mr-1"></i>Admin
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- HERO -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-violet-200 text-sm font-medium mb-1">Administration</p>
                    <h2 class="display text-3xl font-semibold mb-2">Tous les rendez-vous</h2>
                    <p class="text-violet-200 text-sm">
                        <%if(rendezvous!=null){%>
                            <%=rendezvous.size()%> rendez-vous enregistré<%=rendezvous.size()>1?"s":""%> sur la plateforme.
                        <%}else{%>Gérez l'ensemble des rendez-vous médicaux.<%}%>
                    </p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(196,181,253,.12);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- ALERTES -->
            <%if(success!=null){%>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700
                        px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i><%=success%>
            </div>
            <%}%>
            <%if(error!=null){%>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700
                        px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i><%=error%>
            </div>
            <%}%>

            <!-- TABLE CARD -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">

                <!-- Barre d'outils -->
                <div class="px-6 py-5 border-b border-slate-100 flex flex-wrap items-center justify-between gap-4">
                    <div class="flex items-center gap-3">
                        <div class="w-8 h-8 rounded-xl bg-violet-50 flex items-center justify-center">
                            <i class="fas fa-list text-violet-500 text-sm"></i>
                        </div>
                        <h3 class="font-bold text-slate-700">Tous les RDV</h3>
                        <%if(rendezvous!=null){%>
                        <span class="bg-slate-100 text-slate-600 text-xs font-bold px-3 py-1 rounded-full">
                            <%=rendezvous.size()%> RDV
                        </span>
                        <%}%>
                    </div>

                    <div class="flex items-center gap-3 flex-wrap">
                        <!-- Filtres statut -->
                        <div class="flex items-center gap-1.5">
                            <button onclick="filterTable('ALL')"        class="filter-btn f-active" id="btn-ALL">Tous</button>
                            <button onclick="filterTable('EN_ATTENTE')" class="filter-btn" id="btn-EN_ATTENTE">
                                <i class="fas fa-hourglass-half mr-1 text-[10px]"></i>En attente
                            </button>
                            <button onclick="filterTable('CONFIRME')"   class="filter-btn" id="btn-CONFIRME">
                                <i class="fas fa-check mr-1 text-[10px]"></i>Confirmés
                            </button>
                            <button onclick="filterTable('ANNULE')"     class="filter-btn" id="btn-ANNULE">
                                <i class="fas fa-xmark mr-1 text-[10px]"></i>Annulés
                            </button>
                        </div>
                        <!-- Recherche -->
                        <div class="search-wrap">
                            <i class="fas fa-magnifying-glass search-icon"></i>
                            <input type="text" class="search-input"
                                   placeholder="Médecin, patient, ID…"
                                   oninput="searchTable(this.value)">
                        </div>
                    </div>
                </div>

                <!-- Tableau -->
                <div class="overflow-x-auto">
                <table class="rdv-table" id="rdvTable">
                    <thead><tr>
                        <th>ID RDV</th>
                        <th>Médecin</th>
                        <th>Patient</th>
                        <th>Date & Heure</th>
                        <th>Statut</th>
                        <th>Actions</th>
                    </tr></thead>
                    <tbody>

                    <%if(rendezvous==null||rendezvous.isEmpty()){%>
                        <tr><td colspan="6" class="text-center py-20">
                            <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                <i class="fas fa-calendar-xmark text-2xl text-slate-200"></i>
                            </div>
                            <p class="text-sm font-bold text-slate-400">Aucun rendez-vous disponible</p>
                            <p class="text-xs text-slate-300 mt-1">Les rendez-vous apparaîtront après les premières prises</p>
                        </td></tr>

                    <%}else{for(RendezVous r:rendezvous){
                        String st  = r.getStatut() != null ? r.getStatut() : "EN_ATTENTE";
                        String pc  = "CONFIRME".equals(st) ? "pill-green"
                                   : "ANNULE".equals(st)   ? "pill-red"
                                   :                          "pill-amber";
                        String nomMed = r.getNomMedecin() != null ? r.getNomMedecin() : r.getIdmed();
                        String nomPat = r.getNomPatient() != null ? r.getNomPatient() : r.getIdpat();
                    %>
                        <tr class="rdv-row"
                            data-statut="<%=st%>"
                            data-search="<%=nomMed.toLowerCase()%> <%=nomPat.toLowerCase()%> <%=r.getIdrdv().toLowerCase()%>">

                            <td>
                                <span class="font-mono text-xs bg-slate-100 text-slate-500 px-2.5 py-1.5 rounded-lg">
                                    #<%=r.getIdrdv()%>
                                </span>
                            </td>

                            <td>
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full bg-gradient-to-br from-blue-100 to-indigo-200
                                                flex items-center justify-center text-blue-700 font-bold text-sm flex-shrink-0">
                                        <%=nomMed.substring(0,1).toUpperCase()%>
                                    </div>
                                    <div>
                                        <div class="font-semibold text-slate-800 text-sm">Dr. <%=nomMed%></div>
                                        <div class="text-xs text-slate-400">
                                            <%=r.getSpecialite()!=null?r.getSpecialite():""%>
                                        </div>
                                    </div>
                                </div>
                            </td>

                            <td>
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full bg-gradient-to-br from-violet-100 to-purple-200
                                                flex items-center justify-center text-violet-700 font-bold text-sm flex-shrink-0">
                                        <%=nomPat.substring(0,1).toUpperCase()%>
                                    </div>
                                    <div class="font-semibold text-slate-800 text-sm"><%=nomPat%></div>
                                </div>
                            </td>

                            <td>
                                <div class="flex items-center gap-2">
                                    <div class="w-7 h-7 rounded-lg bg-slate-50 flex items-center justify-center">
                                        <i class="fas fa-clock text-slate-400 text-xs"></i>
                                    </div>
                                    <span class="text-sm text-slate-600 font-medium"><%=r.getDateRdv()%></span>
                                </div>
                            </td>

                            <td><span class="pill <%=pc%>"><%=st%></span></td>

                            <td>
                                <div class="flex items-center gap-2">
                                    <%-- Confirmer si EN_ATTENTE --%>
                                    <%if("EN_ATTENTE".equals(st)){%>
                                    <a href="<%=request.getContextPath()%>/admin/rendezvous?action=confirmer&id=<%=r.getIdrdv()%>"
                                       class="inline-flex items-center gap-1.5 text-xs font-bold px-3 py-2 rounded-lg
                                              bg-emerald-50 text-emerald-600 hover:bg-emerald-100 transition-all">
                                        <i class="fas fa-check"></i>Confirmer
                                    </a>
                                    <%}%>
                                    <%-- Annuler si pas encore annulé --%>
                                    <%if(!"ANNULE".equals(st)){%>
                                    <a href="<%=request.getContextPath()%>/admin/rendezvous?action=annuler&id=<%=r.getIdrdv()%>"
                                       onclick="return confirm('Annuler le RDV #<%=r.getIdrdv()%> ?')"
                                       class="inline-flex items-center gap-1.5 text-xs font-bold px-3 py-2 rounded-lg
                                              bg-amber-50 text-amber-600 hover:bg-amber-100 transition-all">
                                        <i class="fas fa-ban"></i>Annuler
                                    </a>
                                    <%}%>
                                    <%-- Supprimer --%>
                                    <a href="<%=request.getContextPath()%>/admin/rendezvous?action=delete&id=<%=r.getIdrdv()%>"
                                       onclick="return confirm('Supprimer définitivement le RDV #<%=r.getIdrdv()%> ?')"
                                       class="inline-flex items-center gap-1.5 text-xs font-bold px-3 py-2 rounded-lg
                                              bg-red-50 text-red-600 hover:bg-red-100 transition-all">
                                        <i class="fas fa-trash"></i>Supprimer
                                    </a>
                                </div>
                            </td>
                        </tr>
                    <%}}%>
                    </tbody>
                </table>
                </div>
            </div>

        </div>
    </div>
</div>

<script>
function filterTable(val) {
    document.querySelectorAll('.filter-btn').forEach(b => b.className = 'filter-btn');
    const btn = document.getElementById('btn-' + val);
    if (val === 'ALL')             btn.classList.add('f-active');
    else if (val === 'CONFIRME')   btn.classList.add('f-green');
    else if (val === 'ANNULE')     btn.classList.add('f-red');
    else if (val === 'EN_ATTENTE') btn.classList.add('f-amber');
    document.querySelectorAll('.rdv-row').forEach(row => {
        row.style.display = (val === 'ALL' || row.dataset.statut === val) ? '' : 'none';
    });
}

function searchTable(val) {
    const q = val.toLowerCase().trim();
    document.querySelectorAll('.rdv-row').forEach(row => {
        row.style.display = (!q || row.dataset.search.includes(q)) ? '' : 'none';
    });
}
</script>
</body>
</html>