<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.Patient"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"MEDECIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    List<Patient> patients = (List<Patient>) request.getAttribute("listePatients");
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <title>Mes Patients — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #2e1065 0%, #4c1d95 50%, #5b21b6 100%); border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0; background: radial-gradient(ellipse at 75% 50%, rgba(167,139,250,.2) 0%, transparent 60%); }
        .search-wrap { position: relative; }
        .search-input { width: 280px; padding: 10px 16px 10px 42px; border: 1.5px solid #e2e8f0; border-radius: 12px; font-size: 14px; color: #0f172a; background: #fff; outline: none; transition: all .2s; }
        .search-input:focus { border-color: #7c3aed; box-shadow: 0 0 0 3px rgba(124,58,237,.1); }
        .search-icon { position: absolute; left: 14px; top: 50%; transform: translateY(-50%); color: #94a3b8; font-size: 13px; }
        .patient-card { background: #fff; border: 1.5px solid #f1f5f9; border-radius: 20px; padding: 22px; transition: all .22s; }
        .patient-card:hover { border-color: #ddd6fe; box-shadow: 0 10px 35px rgba(124,58,237,.08); transform: translateY(-3px); }
        .av-0 { background: linear-gradient(135deg,#dbeafe,#bfdbfe); color: #1d4ed8; }
        .av-1 { background: linear-gradient(135deg,#d1fae5,#a7f3d0); color: #065f46; }
        .av-2 { background: linear-gradient(135deg,#ede9fe,#ddd6fe); color: #5b21b6; }
        .av-3 { background: linear-gradient(135deg,#fef3c7,#fde68a); color: #92400e; }
        .av-4 { background: linear-gradient(135deg,#fce7f3,#fbcfe8); color: #9d174d; }
        .av-5 { background: linear-gradient(135deg,#e0f2fe,#bae6fd); color: #0c4a6e; }
        .view-toggle { display: flex; border: 1.5px solid #e2e8f0; border-radius: 10px; overflow: hidden; }
        .view-btn { padding: 7px 13px; border: none; background: #fff; color: #94a3b8; cursor: pointer; transition: all .15s; font-size: 13px; }
        .view-btn.active { background: #7c3aed; color: #fff; }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
        @keyframes fadeUp { from { opacity:0; transform:translateY(12px) } to { opacity:1; transform:translateY(0) } }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay: .1s } .d2 { animation-delay: .15s }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- Header -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-violet-50 flex items-center justify-center">
                    <i class="fas fa-users text-violet-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Espace Médecin</div>
                    <h1 class="text-lg font-bold text-slate-800">Mes patients</h1>
                </div>
            </div>
            <span class="bg-violet-50 text-violet-700 text-xs font-bold px-4 py-2 rounded-full border border-violet-100">
                <i class="fas fa-user-doctor mr-1"></i>Médecin
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-violet-200 text-sm font-medium mb-1">Suivi médical</p>
                    <h2 class="display text-3xl font-semibold mb-2">Mes patients consultés</h2>
                    <p class="text-violet-200 text-sm">
                        Retrouvez tous vos patients
                        <% if (patients != null) { %>
                            — <strong class="text-white"><%= patients.size() %> patient<%= patients.size() > 1 ? "s" : "" %></strong> au total
                        <% } %>
                    </p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;background:rgba(167,139,250,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- Erreur -->
            <% if (error != null) { %>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i> <%= error %>
            </div>
            <% } %>

            <!-- Barre outils -->
            <div class="flex items-center justify-between mb-6 fade-up d1">
                <div class="search-wrap">
                    <i class="fas fa-magnifying-glass search-icon"></i>
                    <input type="text" class="search-input" placeholder="Rechercher un patient…" oninput="searchPatients(this.value)">
                </div>
                <div class="view-toggle">
                    <button class="view-btn active" onclick="setView('card', this)" title="Cartes"><i class="fas fa-grip"></i></button>
                    <button class="view-btn" onclick="setView('table', this)" title="Tableau"><i class="fas fa-list"></i></button>
                </div>
            </div>

            <!-- VUE CARTES -->
            <div class="grid grid-cols-3 gap-5 fade-up d2" id="cardView">
            <% if (patients == null || patients.isEmpty()) { %>
                <div class="col-span-3 text-center py-20 bg-white rounded-2xl border border-slate-100">
                    <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                        <i class="fas fa-users text-2xl text-slate-200"></i>
                    </div>
                    <p class="text-sm font-bold text-slate-400">Aucun patient trouvé</p>
                    <p class="text-xs text-slate-300 mt-1">Vos patients apparaîtront après consultation</p>
                </div>
            <% } else { int idx = 0; for (Patient p : patients) { %>
                <div class="patient-card patient-item" data-name="<%= p.getNomPat() != null ? p.getNomPat().toLowerCase() : "" %>">
                    <div class="flex items-start justify-between mb-4">
                        <div class="av-<%= idx % 6 %> flex items-center justify-center font-bold text-2xl flex-shrink-0 rounded-2xl" style="width:52px;height:52px;">
                            <%= p.getNomPat() != null ? p.getNomPat().substring(0, 1).toUpperCase() : "?" %>
                        </div>
                        <span class="text-[10px] font-bold text-slate-400 bg-slate-50 border border-slate-100 px-2 py-1 rounded-full">
                            <%= p.getIdpat() %>
                        </span>
                    </div>
                    <h4 class="font-bold text-slate-800 text-base mb-1"><%= p.getNomPat() %></h4>
                    <% if (p.getEmail() != null) { %>
                    <p class="text-xs text-slate-400 mb-1 flex items-center gap-1.5 truncate">
                        <i class="fas fa-envelope text-slate-300 flex-shrink-0"></i><%= p.getEmail() %>
                    </p>
                    <% } %>
                    <% if (p.getDateNais() != null) { %>
                    <p class="text-xs text-slate-400 flex items-center gap-1.5">
                        <i class="fas fa-cake-candles text-slate-300 flex-shrink-0"></i><%= p.getDateNais() %>
                    </p>
                    <% } %>
                    <div class="mt-4 pt-4 border-t border-slate-50 flex items-center justify-between">
                        <span class="text-xs text-violet-600 font-semibold bg-violet-50 px-2.5 py-1 rounded-full">Patient</span>
                        <i class="fas fa-chevron-right text-slate-200 text-xs"></i>
                    </div>
                </div>
            <% idx++; } } %>
            </div>

            <!-- VUE TABLEAU -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d2" id="tableView" style="display:none">
                <table class="w-full" style="border-collapse:separate;border-spacing:0">
                    <thead>
                        <tr class="bg-slate-50 border-b border-slate-100">
                            <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">Patient</th>
                            <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">Email</th>
                            <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">Date de naissance</th>
                            <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">Statut</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-50">
                    <% if (patients == null || patients.isEmpty()) { %>
                        <tr><td colspan="4" class="text-center py-16 text-sm text-slate-400">Aucun patient</td></tr>
                    <% } else { int ti = 0; for (Patient p : patients) { %>
                        <tr class="patient-item hover:bg-slate-50 transition-colors" data-name="<%= p.getNomPat() != null ? p.getNomPat().toLowerCase() : "" %>">
                            <td class="px-6 py-4">
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full av-<%= ti % 6 %> flex items-center justify-center font-bold text-sm flex-shrink-0">
                                        <%= p.getNomPat() != null ? p.getNomPat().substring(0, 1).toUpperCase() : "?" %>
                                    </div>
                                    <div>
                                        <div class="font-semibold text-slate-800 text-sm"><%= p.getNomPat() %></div>
                                        <div class="text-xs text-slate-400"><%= p.getIdpat() %></div>
                                    </div>
                                </div>
                            </td>
                            <td class="px-6 py-4 text-sm text-slate-500"><%= p.getEmail() != null ? p.getEmail() : "—" %></td>
                            <td class="px-6 py-4 text-sm text-slate-500"><%= p.getDateNais() != null ? p.getDateNais() : "—" %></td>
                            <td class="px-6 py-4">
                                <span class="inline-flex items-center gap-1.5 text-xs font-bold px-3 py-1.5 rounded-full bg-violet-50 text-violet-700">
                                    <span class="w-1.5 h-1.5 rounded-full bg-violet-500"></span>Patient
                                </span>
                            </td>
                        </tr>
                    <% ti++; } } %>
                    </tbody>
                </table>
            </div>

        </div>
    </div>
</div>

<script>
function setView(mode, btn) {
    document.querySelectorAll('.view-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
    document.getElementById('cardView').style.display  = mode === 'card'  ? 'grid'  : 'none';
    document.getElementById('tableView').style.display = mode === 'table' ? 'block' : 'none';
}
function searchPatients(val) {
    const q = val.toLowerCase().trim();
    document.querySelectorAll('.patient-item').forEach(el => {
        el.style.display = (!q || el.dataset.name.includes(q)) ? '' : 'none';
    });
}
</script>
</body>
</html>