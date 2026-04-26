<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    if (currentUser == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<String[]> horaires = (List<String[]>) request.getAttribute("horaires");
    String idmed = request.getParameter("idmed");
    String nomMedecin = (String) request.getAttribute("nomMedecin");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Horaires — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #064e3b 0%, #065f46 50%, #047857 100%);
                border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0;
                        background: radial-gradient(ellipse at 75% 50%, rgba(167,243,208,.2) 0%, transparent 60%); }
        .slot-card { background: #fff; border: 1.5px solid #f1f5f9; border-radius: 16px;
                     padding: 18px 22px; transition: all .2s; display: flex;
                     align-items: center; justify-content: space-between; }
        .slot-card:hover { border-color: #a7f3d0; box-shadow: 0 8px 25px rgba(5,150,105,.08);
                           transform: translateY(-2px); }
        ::-webkit-scrollbar { width: 3px; }
        ::-webkit-scrollbar-thumb { background: #334155; border-radius: 4px; }
        @keyframes fadeUp { from { opacity:0; transform:translateY(12px) } to { opacity:1; transform:translateY(0) } }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay:.1s }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-emerald-50 flex items-center justify-center">
                    <i class="fas fa-clock text-emerald-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Espace Patient</div>
                    <h1 class="text-lg font-bold text-slate-800">Horaires disponibles</h1>
                </div>
            </div>
            <a href="<%= request.getContextPath() %>/searchMedecin"
               class="text-xs font-bold text-slate-500 hover:text-slate-700 flex items-center gap-2
                      bg-slate-100 px-4 py-2 rounded-full transition-all">
                <i class="fas fa-arrow-left"></i> Retour
            </a>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-emerald-200 text-sm font-medium mb-1">Disponibilités</p>
                    <h2 class="display text-3xl font-semibold mb-2">
                        <%= nomMedecin != null ? "Dr. " + nomMedecin : "Créneaux disponibles" %>
                    </h2>
                    <p class="text-emerald-200 text-sm">Choisissez un créneau et prenez votre rendez-vous.</p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(167,243,208,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <% if (horaires == null || horaires.isEmpty()) { %>
            <div class="text-center py-20 bg-white rounded-2xl border border-slate-100 fade-up d1">
                <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-clock text-2xl text-slate-200"></i>
                </div>
                <p class="text-sm font-bold text-slate-400">Aucun horaire disponible</p>
            </div>
            <% } else { %>
            <div class="flex flex-col gap-3 fade-up d1">
            <% for (String[] h : horaires) { %>
                <div class="slot-card">
                    <div class="flex items-center gap-4">
                        <div class="w-10 h-10 rounded-xl bg-emerald-50 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-calendar-day text-emerald-600 text-sm"></i>
                        </div>
                        <div>
                            <div class="font-bold text-slate-800"><%= h[1] %></div>
                            <div class="text-xs text-slate-400 mt-0.5">
                                <i class="fas fa-clock mr-1"></i><%= h[2] %> — <%= h[3] %>
                            </div>
                        </div>
                    </div>
                    <a href="<%= request.getContextPath() %>/prendreRdv?idmed=<%= h[0] %>"
                       class="inline-flex items-center gap-2 text-xs font-bold px-4 py-2.5 rounded-xl
                              bg-emerald-600 text-white hover:bg-emerald-700 transition-all">
                        <i class="fas fa-calendar-plus"></i> Prendre RDV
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