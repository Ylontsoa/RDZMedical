<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String _nav_User = null;
    String _nav_Role = null;
    String _nav_Path = request.getRequestURI();

    Object _nav_SessionUser = session.getAttribute("user");

    if (_nav_SessionUser instanceof String) {
        _nav_User = (String) _nav_SessionUser;
    } else if (_nav_SessionUser != null) {
        try {
            com.rdzmedical.model.User _nav_UserObj = (com.rdzmedical.model.User) _nav_SessionUser;
            _nav_User = _nav_UserObj.getNom();
        } catch (Exception _nav_e) {
            _nav_User = _nav_SessionUser.toString();
        }
    }
    _nav_Role = (String) session.getAttribute("role");
%>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,400;9..40,500;9..40,600;9..40,700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<script src="https://cdn.tailwindcss.com"></script>
<style>
    .sidebar-gradient { background: linear-gradient(180deg, #0f172a 0%, #1e293b 100%); }
    .nav-link { transition: all 0.18s ease; position: relative; }
    .nav-link:hover .icon-box { transform: scale(1.08); }
    .nav-link.active-link { background: rgba(255,255,255,0.08) !important; }
    .nav-link.active-link .nav-label { color: white !important; }
    .nav-link.active-link::before {
        content: '';
        position: absolute; left: 0; top: 50%;
        transform: translateY(-50%);
        width: 3px; height: 60%;
        border-radius: 0 3px 3px 0;
    }
    .nav-link.active-link.c-indigo::before  { background: #818cf8; }
    .nav-link.active-link.c-blue::before    { background: #60a5fa; }
    .nav-link.active-link.c-emerald::before { background: #34d399; }
    .nav-link.active-link.c-violet::before  { background: #a78bfa; }
    .nav-link.active-link.c-amber::before   { background: #fbbf24; }
    .nav-link.active-link.c-red::before     { background: #f87171; }
    .nav-link.active-link.c-yellow::before  { background: #fde047; }
    .nav-link.active-link.c-pink::before    { background: #f472b6; }
    ::-webkit-scrollbar { width: 3px; }
    ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
    .section-label {
        font-size: 9px; font-weight: 800;
        letter-spacing: .1em; text-transform: uppercase;
        color: #475569; padding: 12px 14px 6px;
        font-family: 'DM Sans', sans-serif;
    }
    .nav-label { font-size: 13px; font-weight: 500; font-family: 'DM Sans', sans-serif; }
    .icon-box { transition: transform 0.18s ease; }
</style>

<%!
    private boolean isActive(String path, String... segments) {
        for (String seg : segments) {
            if (path != null && path.contains(seg)) return true;
        }
        return false;
    }
%>

<div class="sidebar-gradient fixed top-0 left-0 h-screen w-64 flex flex-col z-50 border-r border-white/5 shadow-2xl overflow-y-auto">

    <!-- Brand -->
    <div class="flex items-center gap-3 px-5 py-5 border-b border-white/10 flex-shrink-0">
        <div class="w-10 h-10 rounded-xl bg-indigo-600 flex items-center justify-center shadow-lg flex-shrink-0">
            <i class="fas fa-stethoscope text-white text-sm"></i>
        </div>
        <div>
            <div class="text-white font-bold text-base tracking-tight" style="font-family:'DM Sans',sans-serif">DocCare</div>
            <div class="text-slate-400 text-[11px]">Plateforme médicale</div>
        </div>
    </div>

    <!-- User Card -->
    <% if (_nav_User != null) { %>
    <div class="mx-3 mt-4 mb-1 bg-white/5 rounded-2xl p-3 flex items-center gap-3 border border-white/10 flex-shrink-0">
        <div class="w-9 h-9 rounded-xl bg-gradient-to-br from-indigo-500 to-purple-600 flex items-center justify-center flex-shrink-0 shadow">
            <span class="text-white font-bold text-sm"><%= _nav_User.substring(0,1).toUpperCase() %></span>
        </div>
        <div class="min-w-0">
            <div class="text-white text-sm font-semibold truncate" style="font-family:'DM Sans',sans-serif"><%= _nav_User %></div>
            <div class="text-[11px] font-bold
                <% if ("PATIENT".equalsIgnoreCase(_nav_Role)) { %>text-blue-400
                <% } else if ("MEDECIN".equalsIgnoreCase(_nav_Role)) { %>text-emerald-400
                <% } else { %>text-amber-400<% } %>">
                <i class="fas fa-circle text-[5px] mr-1 align-middle animate-pulse"></i><%= _nav_Role %>
            </div>
        </div>
        <div class="ml-auto w-2 h-2 bg-emerald-400 rounded-full flex-shrink-0"></div>
    </div>
    <% } %>

    <!-- Nav -->
    <nav class="flex-1 px-2 py-2 space-y-0.5">

        <!-- ===== PATIENT ===== -->
        <% if ("PATIENT".equalsIgnoreCase(_nav_Role)) { %>
        <div class="section-label">Espace Patient</div>

        <a href="<%= request.getContextPath() %>/patientDashboard"
           class="nav-link c-indigo flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"patientDashboard") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-indigo-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-house text-indigo-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Tableau de bord</span>
        </a>

        <a href="<%= request.getContextPath() %>/searchMedecin"
           class="nav-link c-blue flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"searchMedecin") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-blue-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-magnifying-glass text-blue-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Trouver un médecin</span>
        </a>

        <a href="<%= request.getContextPath() %>/prendreRdv"
           class="nav-link c-emerald flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"prendreRdv") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-emerald-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-plus text-emerald-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Prendre un RDV</span>
        </a>

        <a href="<%= request.getContextPath() %>/mesRdv"
           class="nav-link c-violet flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"mesRdv") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-violet-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-check text-violet-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Mes rendez-vous</span>
        </a>

        <a href="<%= request.getContextPath() %>/horaires"
           class="nav-link c-amber flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"horaires") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-amber-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-clock text-amber-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Horaires</span>
        </a>

        <a href="<%= request.getContextPath() %>/annulationPatient"
           class="nav-link c-red flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"annulationPatient") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-red-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-xmark text-red-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Annuler un RDV</span>
        </a>

        <!-- ===== MEDECIN ===== -->
        <% } else if ("MEDECIN".equalsIgnoreCase(_nav_Role)) { %>
        <div class="section-label">Espace Médecin</div>

        <a href="<%= request.getContextPath() %>/medecinDashboard"
           class="nav-link c-indigo flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"medecinDashboard") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-indigo-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-house text-indigo-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Tableau de bord</span>
        </a>

        <a href="<%= request.getContextPath() %>/mesRdvMedecin"
           class="nav-link c-blue flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"mesRdvMedecin") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-blue-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-days text-blue-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Mes rendez-vous</span>
        </a>

        <a href="<%= request.getContextPath() %>/disponibilites"
           class="nav-link c-emerald flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"disponibilites") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-emerald-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-circle-check text-emerald-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Disponibilités</span>
        </a>

        <a href="<%= request.getContextPath() %>/annulationMedecin"
           class="nav-link c-red flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"annulationMedecin") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-red-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-xmark text-red-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Annuler un RDV</span>
        </a>

        <a href="<%= request.getContextPath() %>/listePatientsConsultes"
           class="nav-link c-violet flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"listePatientsConsultes") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-violet-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-users text-violet-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Mes patients</span>
        </a>

        <!-- ===== ADMIN ===== -->
        <% } else if ("ADMIN".equalsIgnoreCase(_nav_Role)) { %>
        <div class="section-label">Administration</div>

        <%-- @WebServlet("/adminDashboard") --%>
        <a href="<%= request.getContextPath() %>/adminDashboard"
           class="nav-link c-indigo flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"adminDashboard") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-indigo-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-gauge text-indigo-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Tableau de bord</span>
        </a>

        <%-- @WebServlet("/admin/patients") --%>
        <a href="<%= request.getContextPath() %>/admin/patients"
           class="nav-link c-emerald flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"admin/patients") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-emerald-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-hospital-user text-emerald-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Patients</span>
        </a>

        <%-- @WebServlet("/admin/rendezvous") --%>
        <a href="<%= request.getContextPath() %>/admin/rendezvous"
           class="nav-link c-amber flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"admin/rendezvous") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-amber-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-calendar-alt text-amber-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Rendez-vous</span>
        </a>

        <%-- @WebServlet("/admin/top-medecin") — CORRIGÉ avec s --%>
        <a href="<%= request.getContextPath() %>/admin/top-medecins"
           class="nav-link c-yellow flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"top-medecins") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-yellow-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-trophy text-yellow-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Top médecins</span>
        </a>

        <%-- @WebServlet("/admin/add-medecin") --%>
        <a href="<%= request.getContextPath() %>/admin/add-medecin"
           class="nav-link c-pink flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-white/5 <%= isActive(_nav_Path,"add-medecin") ? "active-link" : "" %>">
            <div class="icon-box w-8 h-8 rounded-lg bg-pink-500/20 flex items-center justify-center flex-shrink-0">
                <i class="fas fa-user-plus text-pink-400 text-xs"></i>
            </div>
            <span class="nav-label text-slate-300 group-hover:text-white transition-colors">Ajouter médecin</span>
        </a>

        <% } %>
    </nav>

    <!-- Logout -->
    <div class="px-2 pb-5 pt-2 border-t border-white/10 mt-2 flex-shrink-0">
        <a href="<%= request.getContextPath() %>/logout"
           class="flex items-center gap-3 px-3 py-2.5 rounded-xl group hover:bg-red-500/10 transition-all">
            <div class="w-8 h-8 rounded-lg bg-red-500/20 flex items-center justify-center flex-shrink-0 group-hover:bg-red-500/30 transition-all">
                <i class="fas fa-right-from-bracket text-red-400 text-xs"></i>
            </div>
            <span class="nav-label text-red-400 font-semibold group-hover:text-red-300 transition-colors">Déconnexion</span>
        </a>
    </div>
</div>