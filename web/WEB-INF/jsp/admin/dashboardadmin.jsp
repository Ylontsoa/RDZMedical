<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.rdzmedical.model.User"%>
<%@page import="com.rdzmedical.dao.RendezVousDAO"%>
<%@page import="com.rdzmedical.dao.MedecinDAO"%>
<%@page import="com.rdzmedical.dao.PatientDAO"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    String userName = currentUser.getNom();

    int totalPatients = 0, totalMedecins = 0, totalRdvs = 0, rdvToday = 0;
    try {
        PatientDAO   pDao = new PatientDAO();
        MedecinDAO   mDao = new MedecinDAO();
        RendezVousDAO rDao = new RendezVousDAO();
        totalPatients = pDao.countAll();
        totalMedecins = mDao.countAll();
        totalRdvs     = rDao.countAll();
        rdvToday      = rDao.countToday();
    } catch (Exception e) { e.printStackTrace(); }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin — DocCare</title>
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

        .hero-banner{background:linear-gradient(135deg,#1e1b4b 0%,#312e81 45%,#4338ca 100%);border-radius:28px;position:relative;overflow:hidden;}
        .hero-banner::before{content:'';position:absolute;inset:0;background:radial-gradient(ellipse at 70% 50%,rgba(129,140,248,.35) 0%,transparent 60%);}
        .orb{position:absolute;border-radius:50%;filter:blur(55px);pointer-events:none;}

        .stat-card{background:#fff;border:1.5px solid #e2e8f0;border-radius:22px;position:relative;overflow:hidden;transition:transform .22s,box-shadow .22s;}
        .stat-card:hover{transform:translateY(-4px);box-shadow:0 16px 48px rgba(0,0,0,.09);}
        .stat-card::after{content:'';position:absolute;top:0;left:0;right:0;height:3px;border-radius:3px 3px 0 0;}
        .card-blue::after   {background:linear-gradient(90deg,#3b82f6,#60a5fa);}
        .card-green::after  {background:linear-gradient(90deg,#059669,#34d399);}
        .card-purple::after {background:linear-gradient(90deg,#7c3aed,#a78bfa);}
        .card-red::after    {background:linear-gradient(90deg,#dc2626,#f87171);}

        .action-card{background:#fff;border:1.5px solid #e2e8f0;border-radius:20px;padding:28px;transition:all .22s;}
        .action-card:hover{border-color:#818cf8;box-shadow:0 12px 40px rgba(99,102,241,.12);transform:translateY(-3px);}

        .quick-link{display:flex;align-items:center;gap:10px;padding:13px 16px;border-radius:14px;border:1.5px solid #e2e8f0;background:#fff;transition:all .2s;text-decoration:none;}
        .quick-link:hover{border-color:#6366f1;background:#eef2ff;transform:translateY(-1px);}

        @keyframes fadeUp{from{opacity:0;transform:translateY(18px)}to{opacity:1;transform:translateY(0)}}
        .fade-up{animation:fadeUp .5s ease both;}
        .d1{animation-delay:.08s}.d2{animation-delay:.16s}.d3{animation-delay:.24s}.d4{animation-delay:.32s}.d5{animation-delay:.4s}
        @keyframes countUp{from{opacity:0;transform:scale(.8)}to{opacity:1;transform:scale(1)}}
        .count-anim{animation:countUp .6s cubic-bezier(.34,1.56,.64,1) both;}
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- TOP BAR -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-4">
                <div class="w-10 h-10 rounded-2xl bg-indigo-50 flex items-center justify-center">
                    <i class="fas fa-gauge text-indigo-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Administration</div>
                    <h1 class="text-xl font-bold text-slate-800">Tableau de bord</h1>
                </div>
            </div>
            <div class="flex items-center gap-3">
                <div class="text-right">
                    <div class="text-sm font-bold text-slate-700"><%= userName %></div>
                    <div class="text-xs text-indigo-500 font-semibold flex items-center gap-1 justify-end">
                        <span class="w-1.5 h-1.5 rounded-full bg-indigo-500 animate-pulse inline-block"></span>Administrateur
                    </div>
                </div>
                <div class="w-11 h-11 rounded-2xl bg-gradient-to-br from-indigo-500 to-purple-600 flex items-center justify-center text-white font-bold text-lg shadow-lg">
                    <%= userName.substring(0,1).toUpperCase() %>
                </div>
            </div>
        </header>

        <main class="p-8 flex-1">

            <!-- HERO -->
            <div class="hero-banner p-8 mb-8 text-white fade-up">
                <div class="orb w-72 h-72 bg-indigo-500/25" style="right:-30px;top:-80px"></div>
                <div class="orb w-48 h-48 bg-purple-400/20" style="right:80px;bottom:-40px"></div>
                <div class="orb w-32 h-32 bg-blue-500/20" style="left:40%;top:-20px"></div>
                <div class="relative z-10 flex flex-col md:flex-row md:items-center md:justify-between gap-6">
                    <div>
                        <span class="inline-flex items-center gap-1.5 bg-white/10 border border-white/20 text-indigo-300 text-[11px] font-bold px-3 py-1.5 rounded-full mb-4">
                            <i class="fas fa-circle text-[6px] animate-pulse"></i>Admin actif
                        </span>
                        <p class="text-indigo-200 text-sm font-medium mb-1">Bienvenue 👑</p>
                        <h2 class="display text-4xl font-bold mb-3"><%= userName %></h2>
                        <p class="text-slate-300 text-sm max-w-md leading-relaxed">Gérez toute la plateforme médicale DocCare depuis votre espace administrateur.</p>
                    </div>
                    <div class="flex gap-4 flex-shrink-0">
                        <div class="bg-white/10 backdrop-blur border border-white/15 rounded-2xl px-6 py-4 text-center min-w-[90px]">
                            <div class="text-3xl font-bold text-white count-anim d2"><%= totalRdvs %></div>
                            <div class="text-indigo-200 text-xs mt-1 font-medium">RDV total</div>
                        </div>
                        <div class="bg-white/10 backdrop-blur border border-white/15 rounded-2xl px-6 py-4 text-center min-w-[90px]">
                            <div class="text-3xl font-bold text-white count-anim d3"><%= rdvToday %></div>
                            <div class="text-indigo-200 text-xs mt-1 font-medium">Aujourd'hui</div>
                        </div>
                    </div>
                </div>
                <div class="relative z-10 flex flex-wrap gap-3 mt-7">
                    <a href="<%= request.getContextPath() %>/admin/medecins"
                       class="inline-flex items-center gap-2 bg-white text-indigo-700 font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-indigo-50 transition-all shadow-md">
                        <i class="fas fa-user-doctor"></i>Médecins
                    </a>
                    <a href="<%= request.getContextPath() %>/admin/patients"
                       class="inline-flex items-center gap-2 bg-white/12 border border-white/25 text-white font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-white/20 transition-all">
                        <i class="fas fa-hospital-user"></i>Patients
                    </a>
                    <a href="<%= request.getContextPath() %>/admin/rendezvous"
                       class="inline-flex items-center gap-2 bg-white/12 border border-white/25 text-white font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-white/20 transition-all">
                        <i class="fas fa-calendar-alt"></i>Rendez-vous
                    </a>
                    <a href="<%= request.getContextPath() %>/admin/top-medecins"
                       class="inline-flex items-center gap-2 bg-white/12 border border-white/25 text-white font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-white/20 transition-all">
                        <i class="fas fa-trophy"></i>Top médecins
                    </a>
                </div>
            </div>

            <!-- STAT CARDS -->
            <div class="grid grid-cols-4 gap-5 mb-8">
                <div class="stat-card card-blue p-6 fade-up d1">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center">
                            <i class="fas fa-hospital-user text-blue-500 text-xl"></i>
                        </div>
                        <span class="text-[10px] font-bold text-blue-500 bg-blue-50 px-2 py-1 rounded-full">Total</span>
                    </div>
                    <div class="text-4xl font-bold text-slate-800 mb-1 count-anim d1"><%= totalPatients %></div>
                    <div class="text-sm text-slate-500 font-medium mb-3">Patients inscrits</div>
                    <a href="<%= request.getContextPath() %>/admin/patients" class="text-xs font-bold text-blue-500 hover:text-blue-700 flex items-center gap-1">
                        Voir la liste <i class="fas fa-arrow-right text-[10px]"></i>
                    </a>
                </div>
                <div class="stat-card card-green p-6 fade-up d2">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-emerald-50 flex items-center justify-center">
                            <i class="fas fa-user-doctor text-emerald-500 text-xl"></i>
                        </div>
                        <span class="text-[10px] font-bold text-emerald-500 bg-emerald-50 px-2 py-1 rounded-full">Actifs</span>
                    </div>
                    <div class="text-4xl font-bold text-slate-800 mb-1 count-anim d2"><%= totalMedecins %></div>
                    <div class="text-sm text-slate-500 font-medium mb-3">Médecins actifs</div>
                    <a href="<%= request.getContextPath() %>/admin/medecins" class="text-xs font-bold text-emerald-500 hover:text-emerald-700 flex items-center gap-1">
                        Gérer <i class="fas fa-arrow-right text-[10px]"></i>
                    </a>
                </div>
                <div class="stat-card card-purple p-6 fade-up d3">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-violet-50 flex items-center justify-center">
                            <i class="fas fa-calendar-check text-violet-500 text-xl"></i>
                        </div>
                        <span class="text-[10px] font-bold text-violet-500 bg-violet-50 px-2 py-1 rounded-full">Total</span>
                    </div>
                    <div class="text-4xl font-bold text-slate-800 mb-1 count-anim d3"><%= totalRdvs %></div>
                    <div class="text-sm text-slate-500 font-medium mb-3">Rendez-vous</div>
                    <a href="<%= request.getContextPath() %>/admin/rendezvous" class="text-xs font-bold text-violet-500 hover:text-violet-700 flex items-center gap-1">
                        Voir tout <i class="fas fa-arrow-right text-[10px]"></i>
                    </a>
                </div>
                <div class="stat-card card-red p-6 fade-up d4">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-red-50 flex items-center justify-center">
                            <i class="fas fa-clock text-red-500 text-xl"></i>
                        </div>
                        <span class="text-[10px] font-bold text-red-500 bg-red-50 px-2 py-1 rounded-full">Aujourd'hui</span>
                    </div>
                    <div class="text-4xl font-bold text-slate-800 mb-1 count-anim d4"><%= rdvToday %></div>
                    <div class="text-sm text-slate-500 font-medium mb-3">RDV du jour</div>
                    <a href="<%= request.getContextPath() %>/admin/rendezvous" class="text-xs font-bold text-red-500 hover:text-red-700 flex items-center gap-1">
                        Consulter <i class="fas fa-arrow-right text-[10px]"></i>
                    </a>
                </div>
            </div>

            <!-- ACTION CARDS -->
            <h2 class="text-lg font-bold text-slate-700 mb-5 fade-up d4">Gestion administrative</h2>
            <div class="grid grid-cols-2 gap-5 mb-6 fade-up d5">

                <div class="action-card">
                    <div class="flex items-center gap-4 mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-user-doctor text-blue-500 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-bold text-slate-800 text-base">Médecins</h3>
                            <p class="text-xs text-slate-400">Gérer les médecins et spécialités</p>
                        </div>
                    </div>
                    <div class="flex gap-3">
                        <a href="<%= request.getContextPath() %>/admin/medecins"
                           class="flex-1 text-center bg-blue-600 hover:bg-blue-700 text-white py-2.5 rounded-xl text-sm font-bold transition-all">
                            <i class="fas fa-list mr-1"></i>Liste
                        </a>
                        <a href="<%= request.getContextPath() %>/admin/add-medecin"
                           class="flex-1 text-center bg-blue-50 hover:bg-blue-100 text-blue-700 py-2.5 rounded-xl text-sm font-bold transition-all border border-blue-100">
                            <i class="fas fa-plus mr-1"></i>Ajouter
                        </a>
                    </div>
                </div>

                <div class="action-card">
                    <div class="flex items-center gap-4 mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-emerald-50 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-hospital-user text-emerald-500 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-bold text-slate-800 text-base">Patients</h3>
                            <p class="text-xs text-slate-400">Gérer les dossiers patients</p>
                        </div>
                    </div>
                    <div class="flex gap-3">
                        <a href="<%= request.getContextPath() %>/admin/patients"
                           class="flex-1 text-center bg-emerald-600 hover:bg-emerald-700 text-white py-2.5 rounded-xl text-sm font-bold transition-all">
                            <i class="fas fa-list mr-1"></i>Liste
                        </a>
                    </div>
                </div>

                <div class="action-card">
                    <div class="flex items-center gap-4 mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-violet-50 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-calendar-alt text-violet-500 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-bold text-slate-800 text-base">Rendez-vous</h3>
                            <p class="text-xs text-slate-400">Tous les RDV de la plateforme</p>
                        </div>
                    </div>
                    <div class="flex gap-3">
                        <a href="<%= request.getContextPath() %>/admin/rendezvous"
                           class="flex-1 text-center bg-violet-600 hover:bg-violet-700 text-white py-2.5 rounded-xl text-sm font-bold transition-all">
                            <i class="fas fa-list mr-1"></i>Voir tout
                        </a>
                    </div>
                </div>

                <div class="action-card">
                    <div class="flex items-center gap-4 mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-amber-50 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-trophy text-amber-500 text-xl"></i>
                        </div>
                        <div>
                            <h3 class="font-bold text-slate-800 text-base">Top Médecins</h3>
                            <p class="text-xs text-slate-400">Classement des plus consultés</p>
                        </div>
                    </div>
                    <div class="flex gap-3">
                        <a href="<%= request.getContextPath() %>/admin/top-medecins"
                           class="flex-1 text-center bg-amber-500 hover:bg-amber-600 text-white py-2.5 rounded-xl text-sm font-bold transition-all">
                            <i class="fas fa-chart-bar mr-1"></i>Classement
                        </a>
                    </div>
                </div>

            </div>
        </main>
    </div>
</div>
</body>
</html>