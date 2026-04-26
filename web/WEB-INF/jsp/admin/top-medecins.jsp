<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%
    String role = (String) session.getAttribute("role");
    if (role == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    List<Object[]> top5 = (List<Object[]>) request.getAttribute("top5");
    if (top5 == null) {
        top5 = new java.util.ArrayList<>();
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Top 5 Médecins - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@300;400;500;600;700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #eff6ff; }
        .display { font-family: 'Playfair Display', serif; }
        .hero {
            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 50%, #3b82f6 100%);
            border-radius: 24px; position: relative; overflow: hidden;
        }
        .hero::before {
            content: ""; position: absolute; inset: 0;
            background: radial-gradient(ellipse at 75% 50%, rgba(147,197,253,.2) 0%, transparent 60%);
        }
        .top-card {
            background: white; border-radius: 20px;
            border: 1px solid #bfdbfe; padding: 24px; transition: 0.25s;
        }
        .top-card:hover { transform: translateY(-4px); box-shadow: 0 18px 40px rgba(59,130,246,.12); }
        .bar-fill { height: 8px; border-radius: 999px; }
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(14px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay: .05s; }
        .d2 { animation-delay: .10s; }
        .d3 { animation-delay: .15s; }
        .d4 { animation-delay: .20s; }
        .d5 { animation-delay: .25s; }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="../nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white border-b border-blue-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-trophy text-blue-500"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Administration</div>
                    <h1 class="text-lg font-bold text-slate-800">Top 5 Médecins</h1>
                </div>
            </div>
            <span class="bg-blue-50 text-blue-700 text-xs font-bold px-4 py-2 rounded-full border border-blue-100">
                <i class="fas fa-chart-line mr-1"></i>Classement
            </span>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-8 text-white mb-8 fade-up">
                <div class="relative z-10">
                    <p class="text-blue-200 text-sm font-medium mb-1">Analyse des performances</p>
                    <h2 class="display text-3xl font-semibold mb-2">🏆 Top 5 des médecins les plus consultés</h2>
                    <p class="text-blue-200 text-sm">Classement basé sur le nombre total de rendez-vous confirmés.</p>
                </div>
            </div>

            <% if (top5.isEmpty()) { %>
            <div class="bg-white rounded-2xl border border-blue-100 py-20 text-center fade-up">
                <div class="w-16 h-16 rounded-2xl bg-blue-50 flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-trophy text-2xl text-blue-200"></i>
                </div>
                <p class="text-sm font-bold text-slate-400">Aucune donnée disponible</p>
                <p class="text-xs text-slate-300 mt-1">Les statistiques apparaîtront après les premiers rendez-vous</p>
            </div>
            <% } else {
                String[] medals    = {"🥇", "🥈", "🥉", "4️⃣", "5️⃣"};
                String[] barColors = {
                    "bg-gradient-to-r from-blue-500 to-indigo-600",
                    "bg-gradient-to-r from-blue-300 to-blue-500",
                    "bg-gradient-to-r from-sky-400 to-blue-500",
                    "bg-gradient-to-r from-indigo-400 to-blue-600",
                    "bg-gradient-to-r from-cyan-400 to-blue-500"
                };
                String[] avatarColors = {
                    "bg-blue-100 text-blue-700",
                    "bg-indigo-100 text-indigo-700",
                    "bg-sky-100 text-sky-700",
                    "bg-blue-100 text-blue-800",
                    "bg-cyan-100 text-cyan-700"
                };
                String[] delays = {"d1","d2","d3","d4","d5"};
                int maxNb = 1;
                for (Object[] row : top5) {
                    int nb = (Integer) row[3];
                    if (nb > maxNb) maxNb = nb;
                }
            %>
            <div class="grid grid-cols-1 gap-4">
            <% for (int i = 0; i < top5.size(); i++) {
                Object[] row = top5.get(i);
                int nb  = (Integer) row[3];
                int pct = (int)(nb * 100.0 / maxNb);
            %>
                <div class="top-card fade-up <%= delays[i] %> flex items-center gap-5">

                    <div class="text-3xl flex-shrink-0"><%= medals[i] %></div>

                    <div class="w-12 h-12 rounded-2xl <%= avatarColors[i] %> flex items-center justify-center font-bold text-xl flex-shrink-0">
                        <%= ((String) row[1]).substring(0,1).toUpperCase() %>
                    </div>

                    <div class="flex-1 min-w-0">
                        <div class="font-bold text-slate-800">Dr. <%= row[1] %></div>
                        <div class="text-xs text-slate-400 mt-1">
                            <i class="fas fa-stethoscope mr-1 text-blue-400"></i><%= row[2] %>
                        </div>
                        <div class="mt-3 bg-blue-50 rounded-full overflow-hidden">
                            <div class="bar-fill <%= barColors[i] %>" style="width:<%= pct %>%"></div>
                        </div>
                    </div>

                    <div class="text-right flex-shrink-0">
                        <div class="text-xl font-bold text-blue-700"><%= nb %></div>
                        <div class="text-xs text-slate-400">consultations</div>
                    </div>

                </div>
            <% } %>
            </div>
            <% } %>

        </div>
    </div>
</div>
</body>
</html>