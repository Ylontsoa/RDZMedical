<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;}
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser==null||!"MEDECIN".equalsIgnoreCase(role)){response.sendRedirect(request.getContextPath()+"/login.jsp");return;}
    List<RendezVous> listeRdv = (List<RendezVous>) request.getAttribute("listeRDV");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <title>Mes Rendez-vous — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        *{font-family:'DM Sans',sans-serif;box-sizing:border-box;}
        body{background:#f0f4f8;}
        .display{font-family:'Playfair Display',serif;}
        .sidebar-gradient{background:linear-gradient(180deg,#0f172a 0%,#1e293b 100%);}
        .nav-link{transition:all .2s;} .nav-link:hover .icon-box{transform:scale(1.08);}
        ::-webkit-scrollbar{width:3px;} ::-webkit-scrollbar-thumb{background:#334155;border-radius:4px;}
        .hero{background:linear-gradient(135deg,#1e3a5f 0%,#0c4a6e 50%,#164e63 100%);border-radius:24px;position:relative;overflow:hidden;}
        .hero::after{content:'';position:absolute;right:-40px;top:-40px;width:280px;height:280px;background:radial-gradient(circle,rgba(59,130,246,.3) 0%,transparent 70%);border-radius:50%;}
        .filter-btn{font-size:12px;font-weight:600;padding:7px 18px;border-radius:10px;border:1.5px solid #e2e8f0;background:#fff;color:#64748b;cursor:pointer;transition:all .2s;font-family:'DM Sans',sans-serif;}
        .filter-btn:hover{border-color:#3b82f6;color:#3b82f6;background:#eff6ff;}
        .filter-btn.f-active{border-color:#3b82f6;color:#3b82f6;background:#eff6ff;}
        .filter-btn.f-green{border-color:#059669;color:#059669;background:#ecfdf5;}
        .filter-btn.f-red{border-color:#dc2626;color:#dc2626;background:#fef2f2;}
        .filter-btn.f-amber{border-color:#d97706;color:#d97706;background:#fffbeb;}
        .rdv-table{width:100%;border-collapse:separate;border-spacing:0;}
        .rdv-table thead th{background:#f8fafc;font-size:10px;font-weight:700;letter-spacing:.07em;text-transform:uppercase;color:#94a3b8;padding:14px 22px;text-align:left;}
        .rdv-table tbody tr{border-bottom:1px solid #f1f5f9;transition:background .15s;}
        .rdv-table tbody tr:hover{background:#f8fafc;}
        .rdv-table tbody td{padding:16px 22px;}
        .pill{display:inline-flex;align-items:center;gap:5px;font-size:11px;font-weight:700;padding:4px 12px;border-radius:999px;}
        .pill-green{background:#d1fae5;color:#065f46;}
        .pill-red{background:#fee2e2;color:#991b1b;}
        .pill-amber{background:#fef3c7;color:#92400e;}
        .action-btn{display:inline-flex;align-items:center;gap:5px;font-size:11px;font-weight:700;padding:6px 13px;border-radius:9px;cursor:pointer;transition:all .15s;border:none;font-family:'DM Sans',sans-serif;}
        .btn-confirm{background:#ecfdf5;color:#059669;} .btn-confirm:hover{background:#d1fae5;}
        .btn-cancel{background:#fef2f2;color:#dc2626;}  .btn-cancel:hover{background:#fee2e2;}
        @keyframes fadeUp{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
        .fade-up{animation:fadeUp .45s ease both;}
        .d1{animation-delay:.1s} .d2{animation-delay:.2s}
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-calendar-days text-blue-500"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Espace Médecin</div>
                    <h1 class="text-lg font-bold text-slate-800">Mes rendez-vous</h1>
                </div>
            </div>
            <span class="bg-blue-50 text-blue-700 text-xs font-bold px-4 py-2 rounded-full border border-blue-100">
                <i class="fas fa-user-doctor mr-1"></i>Médecin
            </span>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-blue-200 text-sm font-medium mb-1">Espace médecin</p>
                    <h2 class="display text-3xl font-semibold mb-2">Liste de vos consultations</h2>
                    <p class="text-blue-200 text-sm">Confirmez, annulez et gérez vos rendez-vous patients en temps réel.</p>
                </div>
            </div>

            <%if(error!=null){%>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-500"></i> <%=error%>
            </div>
            <%}%>

            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">

                <div class="px-6 py-4 border-b border-slate-100 flex flex-wrap items-center justify-between gap-3">
                    <div class="flex items-center gap-3">
                        <h3 class="font-bold text-slate-700">Toutes les consultations</h3>
                        <%if(listeRdv!=null){%>
                        <span class="bg-slate-100 text-slate-600 text-xs font-bold px-3 py-1 rounded-full"><%=listeRdv.size()%> RDV</span>
                        <%}%>
                    </div>
                    <div class="flex items-center gap-2">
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
                </div>

                <div class="overflow-x-auto">
                <table class="rdv-table" id="rdvTable">
                    <thead><tr>
                        <th>ID RDV</th>
                        <th>Patient</th>
                        <th>Date & Heure</th>
                        <th>Statut</th>
                        <th>Actions</th>
                    </tr></thead>
                    <tbody>
                    <%if(listeRdv==null||listeRdv.isEmpty()){%>
                        <tr><td colspan="5" class="text-center py-20">
                            <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                <i class="fas fa-calendar-xmark text-2xl text-slate-200"></i>
                            </div>
                            <p class="text-sm font-bold text-slate-400">Aucun rendez-vous trouvé</p>
                        </td></tr>
                    <%}else{for(RendezVous r:listeRdv){
                        String st=r.getStatut();
                        String pc="CONFIRME".equals(st)?"pill-green":"ANNULE".equals(st)?"pill-red":"pill-amber";
                    %>
                        <tr data-statut="<%=st%>">
                            <td><span class="font-mono text-xs bg-slate-100 text-slate-500 px-2.5 py-1.5 rounded-lg">#<%=r.getIdrdv()%></span></td>
                            <td>
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full bg-gradient-to-br from-blue-100 to-indigo-200 flex items-center justify-center text-blue-700 font-bold text-sm flex-shrink-0">
                                        <%=r.getNomPatient()!=null?r.getNomPatient().substring(0,1).toUpperCase():"?"%>
                                    </div>
                                    <div>
                                        <div class="font-semibold text-slate-800 text-sm"><%=r.getNomPatient()!=null?r.getNomPatient():"—"%></div>
                                        <div class="text-xs text-slate-400"><%=r.getIdpat()%></div>
                                    </div>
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
                                <%if("EN_ATTENTE".equals(st)){%>
                                    <%-- CORRIGÉ : idrdv est String dans RendezVous --%>
                                    <a href="<%=request.getContextPath()%>/confirmerRdv?idrdv=<%=r.getIdrdv()%>"
                                       class="action-btn btn-confirm">
                                        <i class="fas fa-check"></i> Confirmer
                                    </a>
                                <%}%>
                                <%if(!"ANNULE".equals(st)){%>
                                    <%-- CORRIGÉ : poste vers /annulationMedecin --%>
                                    <form action="<%=request.getContextPath()%>/annulationMedecin" method="post"
                                          onsubmit="return confirm('Annuler le RDV #<%=r.getIdrdv()%> ?')"
                                          style="display:inline">
                                        <input type="hidden" name="idrdv" value="<%=r.getIdrdv()%>">
                                        <button type="submit" class="action-btn btn-cancel">
                                            <i class="fas fa-xmark"></i> Annuler
                                        </button>
                                    </form>
                                <%}%>
                                <%if("ANNULE".equals(st)){%>
                                    <span class="text-xs text-slate-300 italic">Déjà annulé</span>
                                <%}%>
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
function filterTable(val){
    document.querySelectorAll('.filter-btn').forEach(b=>b.className='filter-btn');
    const btn=document.getElementById('btn-'+val);
    if(val==='ALL')             btn.classList.add('f-active');
    else if(val==='CONFIRME')   btn.classList.add('f-green');
    else if(val==='ANNULE')     btn.classList.add('f-red');
    else if(val==='EN_ATTENTE') btn.classList.add('f-amber');
    document.querySelectorAll('#rdvTable tbody tr[data-statut]').forEach(row=>{
        row.style.display=(val==='ALL'||row.dataset.statut===val)?'':'none';
    });
}
</script>
</body>
</html>