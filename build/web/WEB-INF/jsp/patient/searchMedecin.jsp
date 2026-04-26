<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.Medecin"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    if (currentUser == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<Medecin> listeMedecins = (List<Medecin>) request.getAttribute("listeMedecins");
    if (listeMedecins == null) listeMedecins = new java.util.ArrayList<>();
    String query = request.getParameter("query");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recherche Médecin — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #0c4a6e 0%, #0369a1 50%, #0284c7 100%);
                border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0;
                        background: radial-gradient(ellipse at 75% 50%, rgba(186,230,253,.2) 0%, transparent 60%); }
        .search-wrap { position: relative; }
        .search-input { width: 100%; padding: 14px 20px 14px 48px; border: 2px solid #e2e8f0;
                        border-radius: 14px; font-size: 14px; color: #0f172a; background: #fff;
                        outline: none; transition: all .2s; font-family: 'DM Sans', sans-serif; }
        .search-input:focus { border-color: #0284c7; box-shadow: 0 0 0 3px rgba(2,132,199,.1); }
        .search-icon { position: absolute; left: 16px; top: 50%; transform: translateY(-50%);
                       color: #94a3b8; font-size: 15px; }
        .med-card { background: #fff; border: 1.5px solid #f1f5f9; border-radius: 20px;
                    padding: 22px; transition: all .22s; }
        .med-card:hover { border-color: #bae6fd; box-shadow: 0 10px 35px rgba(2,132,199,.1);
                          transform: translateY(-3px); }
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

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4
                       flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-sky-50 flex items-center justify-center">
                    <i class="fas fa-magnifying-glass text-sky-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        Espace Patient
                    </div>
                    <h1 class="text-lg font-bold text-slate-800">Trouver un médecin</h1>
                </div>
            </div>
            <span class="bg-sky-50 text-sky-700 text-xs font-bold px-4 py-2
                         rounded-full border border-sky-100">
                <i class="fas fa-user-doctor mr-1"></i><%= listeMedecins.size() %> médecin(s)
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-sky-200 text-sm font-medium mb-1">Annuaire médical</p>
                    <h2 class="display text-3xl font-semibold mb-4">Trouver un médecin</h2>
                    <form action="<%= request.getContextPath() %>/searchMedecin" method="get">
                        <div class="search-wrap max-w-lg">
                            <i class="fas fa-magnifying-glass search-icon" style="color:#94a3b8"></i>
                            <input type="text" name="query"
                                   value="<%= query != null ? query : "" %>"
                                   class="search-input"
                                   placeholder="Nom, spécialité, lieu…">
                        </div>
                    </form>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(186,230,253,.15);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- Grille médecins -->
            <div class="grid grid-cols-3 gap-5 fade-up d1">
            <% if (listeMedecins.isEmpty()) { %>
                <div class="col-span-3 text-center py-20 bg-white rounded-2xl border border-slate-100">
                    <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center
                                justify-center mx-auto mb-3">
                        <i class="fas fa-user-doctor text-2xl text-slate-200"></i>
                    </div>
                    <p class="text-sm font-bold text-slate-400">Aucun médecin trouvé</p>
                    <p class="text-xs text-slate-300 mt-1">Modifiez votre recherche</p>
                </div>
            <% } else { for (Medecin med : listeMedecins) { %>
                <div class="med-card">
                    <div class="flex items-start justify-between mb-4">
                        <div class="w-12 h-12 rounded-2xl bg-gradient-to-br from-sky-100 to-blue-200
                                    flex items-center justify-center text-sky-700 font-bold text-xl flex-shrink-0">
                            <%= med.getNommed() != null
                                ? med.getNommed().substring(0,1).toUpperCase() : "?" %>
                        </div>
                        <span class="text-[10px] font-bold text-slate-400 bg-slate-50
                                     border border-slate-100 px-2 py-1 rounded-full">
                            <%= med.getIdmed() %>
                        </span>
                    </div>
                    <h4 class="font-bold text-slate-800 text-base mb-1">
                        Dr. <%= med.getNommed() %>
                    </h4>
                    <p class="text-xs text-sky-600 font-semibold bg-sky-50 inline-block
                              px-2.5 py-1 rounded-full mb-3">
                        <%= med.getSpecialite() %>
                    </p>
                    <% if (med.getLieu() != null) { %>
                    <p class="text-xs text-slate-400 flex items-center gap-1.5 mb-1">
                        <i class="fas fa-location-dot text-slate-300 flex-shrink-0"></i>
                        <%= med.getLieu() %>
                    </p>
                    <% } %>
                    <p class="text-xs text-slate-400 flex items-center gap-1.5 mb-4">
                        <i class="fas fa-coins text-slate-300 flex-shrink-0"></i>
                        <%= med.getTauxHoraire() %> Ar / consultation
                    </p>
                    <div class="flex gap-2">
                        <a href="<%= request.getContextPath() %>/horaires?idmed=<%= med.getIdmed() %>"
                           class="flex-1 text-center text-xs font-bold py-2.5 rounded-xl
                                  bg-slate-50 text-slate-600 border border-slate-200
                                  hover:bg-slate-100 transition-all">
                            <i class="fas fa-clock mr-1"></i>Horaires
                        </a>
                        <a href="<%= request.getContextPath() %>/prendreRdv?idmed=<%= med.getIdmed() %>"
                           class="flex-1 text-center text-xs font-bold py-2.5 rounded-xl
                                  bg-sky-600 text-white hover:bg-sky-700 transition-all">
                            <i class="fas fa-calendar-plus mr-1"></i>RDV
                        </a>
                    </div>
                </div>
            <% } } %>
            </div>

        </div>
    </div>
</div>
</body>
</html>