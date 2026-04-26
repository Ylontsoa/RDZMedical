<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.rdzmedical.dao.RendezVousDAO"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%@page import="java.util.List"%>
<%
    User currentUser = (User) session.getAttribute("user");
    String role = (String) session.getAttribute("role");
    if (currentUser == null || role == null || !"MEDECIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    String userId   = String.valueOf(currentUser.getId());
    String userName = currentUser.getNom();
    RendezVousDAO rdvDAO      = new RendezVousDAO();
    List<RendezVous> upcoming = rdvDAO.getUpcomingRdvByMedecin(userId);
    int totalRdvs  = rdvDAO.countByMedecin(userId);
    int rdvsAVenir = rdvDAO.countUpcomingByMedecin(userId);
    int patCount   = rdvDAO.countDistinctPatientsByMedecin(userId);
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Espace Médecin — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;0,9..40,700;1,9..40,300&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .sidebar-gradient { background: linear-gradient(180deg,#0f172a 0%,#1e293b 100%); }
        .nav-link { transition: all 0.2s; }
        .nav-link:hover .icon-box { transform: scale(1.08); }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }

        /* Hero */
        .hero-banner {
            background: linear-gradient(135deg,#0f172a 0%,#1e3a5f 45%,#064e3b 100%);
            border-radius: 28px; position: relative; overflow: hidden;
        }
        .hero-banner::before {
            content:''; position:absolute; inset:0;
            background: radial-gradient(ellipse at 70% 50%,rgba(5,150,105,.35) 0%,transparent 60%);
        }
        .orb {
            position:absolute; border-radius:50%; filter:blur(55px); pointer-events:none;
        }

        /* Stat cards */
        .stat-card {
            background:#fff; border:1.5px solid #e2e8f0; border-radius:22px;
            position:relative; overflow:hidden;
            transition: transform 0.22s, box-shadow 0.22s;
        }
        .stat-card:hover { transform:translateY(-4px); box-shadow:0 16px 48px rgba(0,0,0,.09); }
        .stat-card::after {
            content:''; position:absolute; top:0; left:0; right:0; height:3px; border-radius:3px 3px 0 0;
        }
        .card-blue::after   { background:linear-gradient(90deg,#3b82f6,#60a5fa); }
        .card-green::after  { background:linear-gradient(90deg,#059669,#34d399); }
        .card-purple::after { background:linear-gradient(90deg,#7c3aed,#a78bfa); }

        /* Quick action buttons */
        .quick-btn {
            display:flex; align-items:center; gap:10px;
            padding:14px 18px; border-radius:16px;
            border:1.5px solid #e2e8f0; background:#fff;
            transition:all 0.2s; cursor:pointer; text-decoration:none;
        }
        .quick-btn:hover { border-color:#059669; background:#f0fdf4; transform:translateY(-1px); box-shadow:0 6px 20px rgba(5,150,105,.1); }

        /* Table */
        .rdv-row { border-bottom:1px solid #f1f5f9; transition:background .15s; }
        .rdv-row:hover { background:#f8fafc; }
        .rdv-row td { padding:15px 22px; }
        .rdv-head th {
            background:#f8fafc; padding:13px 22px;
            font-size:10px; font-weight:700; letter-spacing:.07em;
            text-transform:uppercase; color:#94a3b8; text-align:left;
        }

        /* Pills */
        .pill { display:inline-flex; align-items:center; gap:5px; font-size:11px; font-weight:700; padding:4px 12px; border-radius:999px; }
        .pill-green  { background:#d1fae5; color:#065f46; }
        .pill-amber  { background:#fef3c7; color:#92400e; }
        .pill-red    { background:#fee2e2; color:#991b1b; }

        /* Animations */
        @keyframes fadeUp { from{opacity:0;transform:translateY(18px)} to{opacity:1;transform:translateY(0)} }
        @keyframes countUp { from{opacity:0;transform:scale(.8)} to{opacity:1;transform:scale(1)} }
        .fade-up { animation:fadeUp .5s ease both; }
        .d1{animation-delay:.08s} .d2{animation-delay:.16s} .d3{animation-delay:.24s} .d4{animation-delay:.32s} .d5{animation-delay:.4s}
        .count-anim { animation:countUp .6s cubic-bezier(.34,1.56,.64,1) both; }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- TOP BAR -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-4">
                <div class="w-10 h-10 rounded-2xl bg-emerald-50 flex items-center justify-center">
                    <i class="fas fa-stethoscope text-emerald-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Tableau de bord</div>
                    <h1 class="text-xl font-bold text-slate-800 leading-tight">Espace Médecin</h1>
                </div>
            </div>
            <div class="flex items-center gap-3">
                <div class="text-right">
                    <div class="text-sm font-bold text-slate-700">Dr. <%= userName %></div>
                    <div class="text-xs text-emerald-500 font-semibold flex items-center gap-1 justify-end">
                        <span class="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse inline-block"></span> En ligne
                    </div>
                </div>
                <div class="w-11 h-11 rounded-2xl bg-gradient-to-br from-emerald-400 to-teal-600 flex items-center justify-center text-white font-bold text-lg shadow-lg">
                    <%= userName.substring(0,1).toUpperCase() %>
                </div>
            </div>
        </header>

        <!-- CONTENT -->
        <main class="p-8 flex-1">

            <!-- HERO -->
            <div class="hero-banner p-8 mb-8 text-white fade-up">
                <!-- Orbs -->
                <div class="orb w-72 h-72 bg-emerald-500/25" style="right:-30px;top:-80px"></div>
                <div class="orb w-48 h-48 bg-teal-400/20" style="right:80px;bottom:-40px"></div>
                <div class="orb w-32 h-32 bg-indigo-500/20" style="left:40%;top:-20px"></div>

                <div class="relative z-10 flex flex-col md:flex-row md:items-center md:justify-between gap-6">
                    <div>
                        <span class="inline-flex items-center gap-1.5 bg-white/10 backdrop-blur-sm border border-white/20 text-emerald-300 text-[11px] font-bold px-3 py-1.5 rounded-full mb-4">
                            <i class="fas fa-circle text-[6px] animate-pulse"></i> Médecin actif
                        </span>
                        <p class="text-emerald-200 text-sm font-medium mb-1">Bonjour 👨‍⚕️</p>
                        <h2 class="display text-4xl font-bold mb-3">Dr. <%= userName %></h2>
                        <p class="text-slate-300 text-sm max-w-md leading-relaxed">
                            Gérez vos consultations, disponibilités et patients depuis votre espace personnel.
                        </p>
                    </div>
                    <!-- Quick stats mini -->
                    <div class="flex gap-4 flex-shrink-0">
                        <div class="bg-white/10 backdrop-blur border border-white/15 rounded-2xl px-6 py-4 text-center min-w-[90px]">
                            <div class="text-3xl font-bold text-white count-anim d2"><%= rdvsAVenir %></div>
                            <div class="text-emerald-200 text-xs mt-1 font-medium">À venir</div>
                        </div>
                        <div class="bg-white/10 backdrop-blur border border-white/15 rounded-2xl px-6 py-4 text-center min-w-[90px]">
                            <div class="text-3xl font-bold text-white count-anim d3"><%= patCount %></div>
                            <div class="text-emerald-200 text-xs mt-1 font-medium">Patients</div>
                        </div>
                    </div>
                </div>

                <!-- Action buttons -->
                <div class="relative z-10 flex flex-wrap gap-3 mt-7">
                    <a href="<%= request.getContextPath() %>/mesRdvMedecin"
                       class="inline-flex items-center gap-2 bg-white text-emerald-700 font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-emerald-50 transition-all shadow-md">
                        <i class="fas fa-calendar-days"></i> Mes rendez-vous
                    </a>
                    <a href="<%= request.getContextPath() %>/disponibilites"
                       class="inline-flex items-center gap-2 bg-white/12 border border-white/25 text-white font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-white/20 transition-all">
                        <i class="fas fa-clock"></i> Disponibilités
                    </a>
                    <a href="<%= request.getContextPath() %>/listePatientsConsultes"
                       class="inline-flex items-center gap-2 bg-white/12 border border-white/25 text-white font-semibold text-sm px-5 py-2.5 rounded-xl hover:bg-white/20 transition-all">
                        <i class="fas fa-users"></i> Mes patients
                    </a>
                </div>
            </div>

            <!-- STAT CARDS -->
            <div class="grid grid-cols-3 gap-5 mb-8">

                <div class="stat-card card-blue p-6 fade-up d1">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center">
                            <i class="fas fa-calendar-clock text-blue-500 text-xl"></i>
                        </div>
                        <span class="pill pill-green text-[10px]">
                            <span class="w-1.5 h-1.5 rounded-full bg-emerald-500"></span>Actif
                        </span>
                    </div>
                    <div class="text-5xl font-bold text-slate-800 mb-1 count-anim d2"><%= rdvsAVenir %></div>
                    <div class="text-sm text-slate-500 font-medium mb-4">RDV à venir</div>
                    <div class="h-1.5 bg-blue-50 rounded-full overflow-hidden">
                        <div class="h-full rounded-full bg-gradient-to-r from-blue-400 to-blue-600"
                             style="width:<%= Math.min(rdvsAVenir * 10, 100) %>%;transition:width 1s ease"></div>
                    </div>
                </div>

                <div class="stat-card card-green p-6 fade-up d2">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-emerald-50 flex items-center justify-center">
                            <i class="fas fa-notes-medical text-emerald-500 text-xl"></i>
                        </div>
                        <span class="pill pill-green text-[10px]">Total</span>
                    </div>
                    <div class="text-5xl font-bold text-slate-800 mb-1 count-anim d3"><%= totalRdvs %></div>
                    <div class="text-sm text-slate-500 font-medium mb-4">Consultations totales</div>
                    <div class="h-1.5 bg-emerald-50 rounded-full overflow-hidden">
                        <div class="h-full rounded-full bg-gradient-to-r from-emerald-400 to-teal-500"
                             style="width:<%= Math.min(totalRdvs * 5, 100) %>%;transition:width 1.2s ease"></div>
                    </div>
                </div>

                <div class="stat-card card-purple p-6 fade-up d3">
                    <div class="flex items-start justify-between mb-5">
                        <div class="w-12 h-12 rounded-2xl bg-violet-50 flex items-center justify-center">
                            <i class="fas fa-users text-violet-500 text-xl"></i>
                        </div>
                        <span class="pill pill-amber text-[10px]">Distincts</span>
                    </div>
                    <div class="text-5xl font-bold text-slate-800 mb-1 count-anim d4"><%= patCount %></div>
                    <div class="text-sm text-slate-500 font-medium mb-4">Patients suivis</div>
                    <div class="h-1.5 bg-violet-50 rounded-full overflow-hidden">
                        <div class="h-full rounded-full bg-gradient-to-r from-violet-400 to-purple-600"
                             style="width:<%= Math.min(patCount * 8, 100) %>%;transition:width 1.4s ease"></div>
                    </div>
                </div>

            </div>

            <!-- QUICK ACTIONS + TABLE ROW -->
            <div class="grid grid-cols-3 gap-5 mb-6">

                <!-- Quick actions -->
                <div class="col-span-1 fade-up d4">
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm p-5 h-full">
                        <h3 class="font-bold text-slate-700 text-sm mb-4 flex items-center gap-2">
                            <i class="fas fa-bolt text-amber-400"></i> Actions rapides
                        </h3>
                        <div class="space-y-3">
                            <a href="<%= request.getContextPath() %>/mesRdvMedecin" class="quick-btn">
                                <div class="w-9 h-9 rounded-xl bg-blue-50 flex items-center justify-center flex-shrink-0">
                                    <i class="fas fa-calendar-days text-blue-500 text-sm"></i>
                                </div>
                                <div>
                                    <div class="text-sm font-semibold text-slate-700">Mes rendez-vous</div>
                                    <div class="text-xs text-slate-400">Gérer les consultations</div>
                                </div>
                                <i class="fas fa-chevron-right text-slate-200 text-xs ml-auto"></i>
                            </a>
                            <a href="<%= request.getContextPath() %>/disponibilites" class="quick-btn">
                                <div class="w-9 h-9 rounded-xl bg-emerald-50 flex items-center justify-center flex-shrink-0">
                                    <i class="fas fa-circle-check text-emerald-500 text-sm"></i>
                                </div>
                                <div>
                                    <div class="text-sm font-semibold text-slate-700">Disponibilités</div>
                                    <div class="text-xs text-slate-400">Définir mes créneaux</div>
                                </div>
                                <i class="fas fa-chevron-right text-slate-200 text-xs ml-auto"></i>
                            </a>
                            <a href="<%= request.getContextPath() %>/listePatientsConsultes" class="quick-btn">
                                <div class="w-9 h-9 rounded-xl bg-violet-50 flex items-center justify-center flex-shrink-0">
                                    <i class="fas fa-users text-violet-500 text-sm"></i>
                                </div>
                                <div>
                                    <div class="text-sm font-semibold text-slate-700">Mes patients</div>
                                    <div class="text-xs text-slate-400">Liste des patients</div>
                                </div>
                                <i class="fas fa-chevron-right text-slate-200 text-xs ml-auto"></i>
                            </a>
                            <a href="<%= request.getContextPath() %>/annulationMedecin" class="quick-btn">
                                <div class="w-9 h-9 rounded-xl bg-red-50 flex items-center justify-center flex-shrink-0">
                                    <i class="fas fa-calendar-xmark text-red-400 text-sm"></i>
                                </div>
                                <div>
                                    <div class="text-sm font-semibold text-slate-700">Annuler un RDV</div>
                                    <div class="text-xs text-slate-400">Gestion annulations</div>
                                </div>
                                <i class="fas fa-chevron-right text-slate-200 text-xs ml-auto"></i>
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Upcoming RDV table -->
                <div class="col-span-2 fade-up d5">
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden h-full">
                        <div class="px-6 py-5 border-b border-slate-100 flex items-center justify-between">
                            <div class="flex items-center gap-3">
                                <div class="w-8 h-8 rounded-xl bg-blue-50 flex items-center justify-center">
                                    <i class="fas fa-calendar-days text-blue-500 text-sm"></i>
                                </div>
                                <h3 class="font-bold text-slate-700">Prochaines consultations</h3>
                            </div>
                            <a href="<%= request.getContextPath() %>/mesRdvMedecin"
                               class="text-xs font-bold text-emerald-600 hover:text-emerald-700 flex items-center gap-1 bg-emerald-50 px-3 py-1.5 rounded-lg">
                                Voir tout <i class="fas fa-arrow-right text-[10px]"></i>
                            </a>
                        </div>
                        <table class="w-full">
                            <thead class="rdv-head"><tr>
                                <th>Patient</th>
                                <th>Spécialité</th>
                                <th>Date & Heure</th>
                                <th>Statut</th>
                            </tr></thead>
                            <tbody>
                            <% if (upcoming == null || upcoming.isEmpty()) { %>
                                <tr><td colspan="4" class="text-center py-14">
                                    <div class="w-14 h-14 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                        <i class="fas fa-calendar-check text-xl text-slate-200"></i>
                                    </div>
                                    <p class="text-sm font-bold text-slate-400">Aucune consultation à venir</p>
                                    <p class="text-xs text-slate-300 mt-1">Les prochains RDV apparaîtront ici</p>
                                </td></tr>
                            <% } else { for (RendezVous rdv : upcoming) {
                                String st = rdv.getStatut();
                                String pc = "CONFIRME".equals(st) ? "pill-green" : "ANNULE".equals(st) ? "pill-red" : "pill-amber";
                            %>
                                <tr class="rdv-row">
                                    <td>
                                        <div class="flex items-center gap-3">
                                            <div class="w-8 h-8 rounded-full bg-gradient-to-br from-blue-100 to-indigo-200 flex items-center justify-center text-blue-700 font-bold text-xs flex-shrink-0">
                                                <%= rdv.getNomPatient()!=null?rdv.getNomPatient().substring(0,1).toUpperCase():"?" %>
                                            </div>
                                            <span class="font-semibold text-slate-700 text-sm"><%= rdv.getNomPatient() %></span>
                                        </div>
                                    </td>
                                    <td><span class="text-slate-500 text-sm"><%= rdv.getSpecialite()!=null?rdv.getSpecialite():"—" %></span></td>
                                    <td>
                                        <div class="flex items-center gap-1.5">
                                            <i class="fas fa-clock text-slate-300 text-xs"></i>
                                            <span class="text-sm text-slate-600"><%= rdv.getDateRdv() %></span>
                                        </div>
                                    </td>
                                    <td><span class="pill <%= pc %>"><%= st %></span></td>
                                </tr>
                            <% } } %>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>

        </main>
    </div>
</div>
</body>
</html>