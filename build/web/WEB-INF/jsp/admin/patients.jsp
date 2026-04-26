<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.Patient"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    String success = (String) request.getAttribute("success");
    String error   = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion Patients — DocCare Admin</title>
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
        .hero{background:linear-gradient(135deg,#064e3b 0%,#065f46 50%,#059669 100%);border-radius:24px;position:relative;overflow:hidden;}
        .hero::before{content:'';position:absolute;inset:0;background:radial-gradient(ellipse at 75% 50%,rgba(52,211,153,.2) 0%,transparent 60%);}
        .pat-table{width:100%;border-collapse:separate;border-spacing:0;}
        .pat-table thead th{background:#f8fafc;font-size:10px;font-weight:700;letter-spacing:.07em;text-transform:uppercase;color:#94a3b8;padding:14px 22px;text-align:left;}
        .pat-table tbody tr{border-bottom:1px solid #f1f5f9;transition:background .15s;}
        .pat-table tbody tr:hover{background:#f8fafc;}
        .pat-table tbody td{padding:15px 22px;}
        .search-input{padding:10px 16px 10px 42px;border:1.5px solid #e2e8f0;border-radius:12px;font-size:14px;color:#0f172a;background:#fff;outline:none;transition:all .2s;font-family:'DM Sans',sans-serif;width:280px;}
        .search-input:focus{border-color:#059669;box-shadow:0 0 0 3px rgba(5,150,105,.1);}
        .search-wrap{position:relative;}
        .search-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#94a3b8;font-size:13px;}
        .av-0{background:linear-gradient(135deg,#dbeafe,#bfdbfe);color:#1d4ed8;}
        .av-1{background:linear-gradient(135deg,#d1fae5,#a7f3d0);color:#065f46;}
        .av-2{background:linear-gradient(135deg,#ede9fe,#ddd6fe);color:#5b21b6;}
        .av-3{background:linear-gradient(135deg,#fef3c7,#fde68a);color:#92400e;}
        .av-4{background:linear-gradient(135deg,#fce7f3,#fbcfe8);color:#9d174d;}
        .av-5{background:linear-gradient(135deg,#e0f2fe,#bae6fd);color:#0c4a6e;}
        @keyframes fadeUp{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
        .fade-up{animation:fadeUp .45s ease both;}
        .d1{animation-delay:.1s}.d2{animation-delay:.2s}
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-emerald-50 flex items-center justify-center">
                    <i class="fas fa-hospital-user text-emerald-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Administration</div>
                    <h1 class="text-lg font-bold text-slate-800">Gestion des patients</h1>
                </div>
            </div>
            <span class="bg-emerald-50 text-emerald-700 text-xs font-bold px-4 py-2 rounded-full border border-emerald-100">
                <i class="fas fa-shield-halved mr-1"></i>Admin
            </span>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-emerald-200 text-sm font-medium mb-1">Administration</p>
                    <h2 class="display text-3xl font-semibold mb-2">Liste des patients</h2>
                    <p class="text-emerald-200 text-sm">
                        <%if(patients!=null){%><%=patients.size()%> patient<%=patients.size()>1?"s":""%> inscrit<%=patients.size()>1?"s":""%> sur la plateforme.<%}%>
                    </p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;background:rgba(52,211,153,.12);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <%if(success!=null){%>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i><%=success%>
            </div>
            <%}%>
            <%if(error!=null){%>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i><%=error%>
            </div>
            <%}%>

            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">
                <div class="px-6 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div class="flex items-center gap-3">
                        <div class="w-8 h-8 rounded-xl bg-emerald-50 flex items-center justify-center">
                            <i class="fas fa-list text-emerald-500 text-sm"></i>
                        </div>
                        <h3 class="font-bold text-slate-700">Tous les patients</h3>
                        <%if(patients!=null){%>
                        <span class="bg-slate-100 text-slate-600 text-xs font-bold px-3 py-1 rounded-full"><%=patients.size()%> patient<%=patients.size()>1?"s":""%></span>
                        <%}%>
                    </div>
                    <div class="search-wrap">
                        <i class="fas fa-magnifying-glass search-icon"></i>
                        <input type="text" class="search-input" placeholder="Rechercher un patient…" oninput="searchTable(this.value)">
                    </div>
                </div>
                <div class="overflow-x-auto">
                <table class="pat-table" id="patTable">
                    <thead><tr>
                        <th>ID Patient</th>
                        <th>Patient</th>
                        <th>Email</th>
                        <th>Date de naissance</th>
                        <th>Actions</th>
                    </tr></thead>
                    <tbody>
                    <%if(patients==null||patients.isEmpty()){%>
                        <tr><td colspan="5" class="text-center py-20">
                            <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                <i class="fas fa-hospital-user text-2xl text-slate-200"></i>
                            </div>
                            <p class="text-sm font-bold text-slate-400">Aucun patient disponible</p>
                        </td></tr>
                    <%}else{int idx=0;for(Patient p:patients){%>
                        <tr class="pat-row" data-search="<%=p.getNomPat()!=null?p.getNomPat().toLowerCase():""%> <%=p.getEmail()!=null?p.getEmail().toLowerCase():""%>">
                            <td><span class="font-mono text-xs bg-slate-100 text-slate-500 px-2.5 py-1.5 rounded-lg"><%=p.getIdpat()%></span></td>
                            <td>
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full av-<%=idx%6%> flex items-center justify-center font-bold text-sm flex-shrink-0">
                                        <%=p.getNomPat()!=null?p.getNomPat().substring(0,1).toUpperCase():"?"%>
                                    </div>
                                    <div class="font-semibold text-slate-800 text-sm"><%=p.getNomPat()%></div>
                                </div>
                            </td>
                            <td><span class="text-sm text-slate-500"><%=p.getEmail()!=null?p.getEmail():"—"%></span></td>
                            <td>
                                <div class="flex items-center gap-1.5 text-sm text-slate-500">
                                    <i class="fas fa-cake-candles text-slate-300 text-xs"></i>
                                    <%=p.getDateNais()!=null?p.getDateNais():"—"%>
                                </div>
                            </td>
                            <td>
                                <div class="flex items-center gap-2">
                                    <a href="<%= request.getContextPath() %>/admin/patients?action=delete&id=<%=p.getIdpat()%>"
                                       onclick="return confirm('Supprimer le patient <%=p.getNomPat()%> ?')"
                                       class="inline-flex items-center gap-1.5 text-xs font-bold px-3 py-2 rounded-lg bg-red-50 text-red-600 hover:bg-red-100 transition-all">
                                        <i class="fas fa-trash"></i>Supprimer
                                    </a>
                                </div>
                            </td>
                        </tr>
                    <%idx++;}}%>
                    </tbody>
                </table>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
function searchTable(val){
    const q=val.toLowerCase().trim();
    document.querySelectorAll('.pat-row').forEach(row=>{
        row.style.display=(!q||row.dataset.search.includes(q))?'':'none';
    });
}
</script>
</body>
</html>