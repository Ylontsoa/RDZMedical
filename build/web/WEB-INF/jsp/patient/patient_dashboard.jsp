<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.dao.RendezVousDAO"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>

<%
    HttpSession sess = request.getSession(false);

    if (sess == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");

    if (currentUser == null || !"PATIENT".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String userId = String.valueOf(currentUser.getId());

    RendezVousDAO rdvDAO = new RendezVousDAO();

    List<RendezVous> upcomingRdvs = rdvDAO.getUpcomingRdvByPatient(userId);

    int totalRdvs    = rdvDAO.countByPatient(userId);
    int rdvsAVenir   = rdvDAO.countUpcomingByPatient(userId);
    int medecinCount = rdvDAO.countDistinctMedecinsByPatient(userId);
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tableau de bord — Patient</title>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        * {
            font-family: 'DM Sans', sans-serif;
            box-sizing: border-box;
        }

        body {
            background: #f0f4f8;
        }

        .display {
            font-family: 'Playfair Display', serif;
        }

        .hero {
            background: linear-gradient(135deg, #1e3a5f 0%, #1d4ed8 50%, #2563eb 100%);
            border-radius: 24px;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            inset: 0;
            background: radial-gradient(
                ellipse at 75% 50%,
                rgba(147,197,253,.2) 0%,
                transparent 60%
            );
        }

        .stat-card {
            background: #fff;
            border-radius: 20px;
            padding: 24px;
            border: 1.5px solid #f1f5f9;
            transition: all .22s;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(0,0,0,.08);
        }

        .rdv-row:hover {
            background: #f8faff;
        }

        .pill {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 12px;
            border-radius: 999px;
        }

        .pill-green {
            background: #d1fae5;
            color: #065f46;
        }

        .pill-amber {
            background: #fef3c7;
            color: #92400e;
        }

        .pill-red {
            background: #fee2e2;
            color: #991b1b;
        }

        ::-webkit-scrollbar {
            width: 3px;
        }

        ::-webkit-scrollbar-thumb {
            background: #334155;
            border-radius: 4px;
        }

        @keyframes fadeUp {
            from {
                opacity: 0;
                transform: translateY(12px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .fade-up {
            animation: fadeUp .45s ease both;
        }

        .d1 { animation-delay: .1s; }
        .d2 { animation-delay: .18s; }
        .d3 { animation-delay: .26s; }
    </style>
</head>

<body class="min-h-screen">

<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- HEADER -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">

            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-house text-blue-600"></i>
                </div>

                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        Espace Patient
                    </div>
                    <h1 class="text-lg font-bold text-slate-800">
                        Tableau de bord
                    </h1>
                </div>
            </div>

            <span class="bg-blue-50 text-blue-700 text-xs font-bold px-4 py-2 rounded-full border border-blue-100">
                <i class="fas fa-user mr-1"></i>
                <%= currentUser.getNom() %>
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- BOUTON TOP 5 EN HAUT + COULEUR BLEUE -->
            <div class="mb-6 fade-up">
                <a href="<%= request.getContextPath() %>/topMedecins"
                   class="inline-flex items-center gap-2 text-sm font-bold px-6 py-3 rounded-xl
                          bg-gradient-to-r from-blue-600 to-blue-500
                          text-white hover:from-blue-700 hover:to-blue-600
                          transition-all shadow-lg shadow-blue-500/20">

                    <i class="fas fa-trophy"></i>
                    Voir le Top 5 des médecins
                </a>
            </div>

            <!-- HERO -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-blue-200 text-sm font-medium mb-1">
                        Bienvenue sur DocCare
                    </p>

                    <h2 class="display text-3xl font-semibold mb-2">
                        Bonjour, <%= currentUser.getNom() %> 👋
                    </h2>

                    <p class="text-blue-200 text-sm">
                        Gérez vos rendez-vous et suivez vos consultations médicales.
                    </p>
                </div>

                <div style="
                    position:absolute;
                    right:-20px;
                    bottom:-30px;
                    width:220px;
                    height:220px;
                    background:rgba(147,197,253,.15);
                    border-radius:50%;
                    filter:blur(50px)">
                </div>
            </div>

            <!-- STATS -->
            <div class="grid grid-cols-3 gap-5 mb-8">

                <div class="stat-card fade-up d1">
                    <div class="flex items-center justify-between mb-4">
                        <div class="w-11 h-11 rounded-2xl bg-blue-50 flex items-center justify-center">
                            <i class="fas fa-calendar-check text-blue-600"></i>
                        </div>

                        <span class="text-xs font-bold text-blue-400 bg-blue-50 px-2 py-1 rounded-full">
                            À venir
                        </span>
                    </div>

                    <div class="text-3xl font-bold text-slate-800 mb-1">
                        <%= rdvsAVenir %>
                    </div>

                    <div class="text-sm text-slate-400 font-medium">
                        Rendez-vous à venir
                    </div>
                </div>

                <div class="stat-card fade-up d2">
                    <div class="flex items-center justify-between mb-4">
                        <div class="w-11 h-11 rounded-2xl bg-emerald-50 flex items-center justify-center">
                            <i class="fas fa-stethoscope text-emerald-600"></i>
                        </div>

                        <span class="text-xs font-bold text-emerald-400 bg-emerald-50 px-2 py-1 rounded-full">
                            Total
                        </span>
                    </div>

                    <div class="text-3xl font-bold text-slate-800 mb-1">
                        <%= totalRdvs %>
                    </div>

                    <div class="text-sm text-slate-400 font-medium">
                        Consultations totales
                    </div>
                </div>

                <div class="stat-card fade-up d3">
                    <div class="flex items-center justify-between mb-4">
                        <div class="w-11 h-11 rounded-2xl bg-violet-50 flex items-center justify-center">
                            <i class="fas fa-user-doctor text-violet-600"></i>
                        </div>

                        <span class="text-xs font-bold text-violet-400 bg-violet-50 px-2 py-1 rounded-full">
                            Distincts
                        </span>
                    </div>

                    <div class="text-3xl font-bold text-slate-800 mb-1">
                        <%= medecinCount %>
                    </div>

                    <div class="text-sm text-slate-400 font-medium">
                        Médecins consultés
                    </div>
                </div>

            </div>

            <!-- TABLEAU RDV -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up">

                <div class="px-6 py-5 border-b border-slate-100 flex items-center justify-between">

                    <div class="flex items-center gap-3">
                        <div class="w-8 h-8 rounded-xl bg-blue-50 flex items-center justify-center">
                            <i class="fas fa-calendar-days text-blue-500 text-sm"></i>
                        </div>

                        <h3 class="font-bold text-slate-700">
                            Prochains rendez-vous
                        </h3>
                    </div>

                    <a href="<%= request.getContextPath() %>/mesRdv"
                       class="text-xs font-bold text-blue-600 hover:text-blue-700 transition-colors">
                        Voir tout
                        <i class="fas fa-arrow-right ml-1"></i>
                    </a>
                </div>

                <div class="overflow-x-auto">

                    <table class="w-full" style="border-collapse:separate; border-spacing:0">

                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-100">
                                <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">
                                    Médecin
                                </th>

                                <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">
                                    Spécialité
                                </th>

                                <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">
                                    Date & Heure
                                </th>

                                <th class="px-6 py-4 text-left text-[10px] font-bold text-slate-400 uppercase tracking-wider">
                                    Statut
                                </th>
                            </tr>
                        </thead>

                        <tbody class="divide-y divide-slate-50">

                        <%
                            if (upcomingRdvs == null || upcomingRdvs.isEmpty()) {
                        %>

                            <tr>
                                <td colspan="4" class="text-center py-16">

                                    <div class="w-14 h-14 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                        <i class="fas fa-calendar text-2xl text-slate-200"></i>
                                    </div>

                                    <p class="text-sm font-bold text-slate-400">
                                        Aucun rendez-vous à venir
                                    </p>

                                </td>
                            </tr>

                        <%
                            } else {
                                for (RendezVous rdv : upcomingRdvs) {

                                    String st = rdv.getStatut();

                                    String pc =
                                        "CONFIRME".equals(st) ? "pill-green" :
                                        "ANNULE".equals(st) ? "pill-red" :
                                        "pill-amber";
                        %>

                            <tr class="rdv-row transition-colors">

                                <td class="px-6 py-4">
                                    <div class="flex items-center gap-3">

                                        <div class="w-9 h-9 rounded-full bg-gradient-to-br from-blue-100 to-indigo-200
                                                    flex items-center justify-center text-blue-700 font-bold text-sm flex-shrink-0">

                                            <%= rdv.getNomMedecin() != null
                                                ? rdv.getNomMedecin().substring(0,1).toUpperCase()
                                                : "?" %>
                                        </div>

                                        <span class="font-semibold text-slate-800 text-sm">
                                            Dr.
                                            <%= rdv.getNomMedecin() != null
                                                ? rdv.getNomMedecin()
                                                : "—" %>
                                        </span>

                                    </div>
                                </td>

                                <td class="px-6 py-4 text-sm text-slate-500">
                                    <%= rdv.getSpecialite() != null
                                        ? rdv.getSpecialite()
                                        : "—" %>
                                </td>

                                <td class="px-6 py-4">
                                    <div class="flex items-center gap-2">

                                        <div class="w-7 h-7 rounded-lg bg-slate-50 flex items-center justify-center">
                                            <i class="fas fa-clock text-slate-400 text-xs"></i>
                                        </div>

                                        <span class="text-sm text-slate-600 font-medium">
                                            <%= rdv.getDateRdv() %>
                                        </span>

                                    </div>
                                </td>

                                <td class="px-6 py-4">
                                    <span class="pill <%= pc %>">
                                        <%= st %>
                                    </span>
                                </td>

                            </tr>

                        <%
                                }
                            }
                        %>

                        </tbody>
                    </table>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>