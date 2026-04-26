<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.User"%>

<%
    HttpSession sess = request.getSession(false);

    if (sess == null || sess.getAttribute("user") == null) {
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
    <title>Top 5 Médecins — DocCare</title>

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

        /* HERO EN BLEU */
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

        .med-card {
            background: #fff;
            border: 1.5px solid #f1f5f9;
            border-radius: 20px;
            padding: 22px;
            transition: all .22s;
        }

        /* HOVER EN BLEU */
        .med-card:hover {
            border-color: #93c5fd;
            box-shadow: 0 10px 35px rgba(37,99,235,.10);
            transform: translateY(-3px);
        }

        .bar-fill {
            height: 6px;
            border-radius: 999px;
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

        .d1 { animation-delay: .05s; }
        .d2 { animation-delay: .10s; }
        .d3 { animation-delay: .15s; }
        .d4 { animation-delay: .20s; }
        .d5 { animation-delay: .25s; }
    </style>
</head>

<body class="min-h-screen">

<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- HEADER -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">

            <div class="flex items-center gap-3">

                <!-- ICON EN BLEU -->
                <div class="w-10 h-10 rounded-2xl bg-blue-50 flex items-center justify-center">
                    <i class="fas fa-trophy text-blue-500"></i>
                </div>

                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        Espace Patient
                    </div>

                    <h1 class="text-lg font-bold text-slate-800">
                        Top 5 Médecins
                    </h1>
                </div>
            </div>

            <a href="<%= request.getContextPath() %>/annulationPatient"
               class="text-xs font-bold text-slate-500 hover:text-slate-700 flex items-center gap-2
                      bg-slate-100 px-4 py-2 rounded-full transition-all">
                <i class="fas fa-arrow-left"></i>
                Retour
            </a>
        </header>

        <div class="p-8 flex-1">

            <!-- HERO -->
            <div class="hero p-7 mb-8 text-white fade-up">

                <div class="relative z-10">
                    <!-- TEXTE EN BLEU CLAIR -->
                    <p class="text-blue-200 text-sm font-medium mb-1">
                        Médecins recommandés
                    </p>

                    <h2 class="display text-3xl font-semibold mb-2">
                        🏆 Top 5 des médecins
                    </h2>

                    <p class="text-blue-200 text-sm">
                        Les médecins les plus consultés sur la plateforme.
                    </p>
                </div>

                <div style="
                    position:absolute;
                    right:-20px;
                    bottom:-30px;
                    width:200px;
                    height:200px;
                    background:rgba(147,197,253,.15);
                    border-radius:50%;
                    filter:blur(50px)">
                </div>
            </div>

            <% if (top5.isEmpty()) { %>

                <div class="text-center py-20 bg-white rounded-2xl border border-slate-100">
                    <i class="fas fa-trophy text-4xl text-slate-200 mb-3 block"></i>
                    <p class="text-sm font-bold text-slate-400">
                        Aucune donnée disponible
                    </p>
                </div>

            <% } else {

                String[] emojis = {"🥇","🥈","🥉","4️⃣","5️⃣"};

                String[] barColors = {
                    "bg-gradient-to-r from-blue-400 to-blue-600",
                    "bg-gradient-to-r from-slate-300 to-slate-400",
                    "bg-gradient-to-r from-indigo-400 to-blue-500",
                    "bg-gradient-to-r from-cyan-400 to-blue-500",
                    "bg-gradient-to-r from-sky-400 to-indigo-500"
                };

                int maxNb = 1;

                for (Object[] r : top5) {
                    int n = (Integer) r[3];
                    if (n > maxNb) maxNb = n;
                }

                String[] delays = {"d1","d2","d3","d4","d5"};
            %>

            <div class="grid grid-cols-1 gap-4">

                <% for (int i = 0; i < top5.size(); i++) {

                    Object[] r = top5.get(i);
                    int nb = (Integer) r[3];
                    int pct = (int)(nb * 100.0 / maxNb);
                %>

                <div class="med-card fade-up <%= delays[i] %> flex items-center gap-5">

                    <div class="text-3xl flex-shrink-0">
                        <%= emojis[i] %>
                    </div>

                    <!-- AVATAR EN BLEU -->
                    <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center
                                text-blue-700 font-bold text-xl flex-shrink-0">

                        <%= ((String) r[1]).substring(0,1).toUpperCase() %>
                    </div>

                    <div class="flex-1 min-w-0">

                        <div class="font-bold text-slate-800">
                            Dr. <%= r[1] %>
                        </div>

                        <div class="text-xs text-slate-400 mt-0.5">
                            <i class="fas fa-stethoscope mr-1"></i>
                            <%= r[2] %>
                        </div>

                        <div class="mt-2 bg-slate-100 rounded-full overflow-hidden">
                            <div class="bar-fill <%= barColors[i] %>"
                                 style="width:<%= pct %>%">
                            </div>
                        </div>
                    </div>

                    <div class="text-right flex-shrink-0">
                        <div class="text-xl font-bold text-slate-700">
                            <%= nb %>
                        </div>

                        <div class="text-xs text-slate-400">
                            RDV
                        </div>
                    </div>

                    <!-- BOUTON RDV EN BLEU -->
                    <a href="<%= request.getContextPath() %>/prendreRdv?idmed=<%= r[0] %>"
                       class="flex-shrink-0 text-xs font-bold px-4 py-2.5 rounded-xl
                              bg-blue-500 text-white hover:bg-blue-600 transition-all">

                        <i class="fas fa-calendar-plus mr-1"></i>
                        RDV
                    </a>

                </div>

                <% } %>

            </div>

            <% } %>

        </div>
    </div>
</div>

</body>
</html>