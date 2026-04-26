<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(role)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter Médecin — DocCare Admin</title>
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
        .hero{background:linear-gradient(135deg,#134e4a 0%,#0f766e 50%,#0d9488 100%);border-radius:24px;position:relative;overflow:hidden;}
        .hero::before{content:'';position:absolute;inset:0;background:radial-gradient(ellipse at 75% 50%,rgba(94,234,212,.2) 0%,transparent 60%);}
        .field-label{display:block;font-size:11px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#64748b;margin-bottom:8px;}
        .field{width:100%;padding:12px 16px;border:1.5px solid #e2e8f0;border-radius:12px;font-size:14px;color:#0f172a;background:#f8fafc;outline:none;transition:all .2s;font-family:'DM Sans',sans-serif;}
        .field:focus{border-color:#0d9488;box-shadow:0 0 0 3px rgba(13,148,136,.12);background:#fff;}
        .field-icon-wrap{position:relative;}
        .field-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#94a3b8;font-size:13px;pointer-events:none;}
        .field-with-icon{padding-left:42px;}
        .submit-btn{padding:13px 28px;background:linear-gradient(135deg,#0f766e,#0d9488);color:#fff;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;border:none;border-radius:13px;cursor:pointer;transition:all .2s;box-shadow:0 4px 15px rgba(13,148,136,.3);}
        .submit-btn:hover{transform:translateY(-2px);box-shadow:0 8px 25px rgba(13,148,136,.35);}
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
                <div class="w-10 h-10 rounded-2xl bg-teal-50 flex items-center justify-center">
                    <i class="fas fa-user-plus text-teal-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Administration</div>
                    <h1 class="text-lg font-bold text-slate-800">Ajouter un médecin</h1>
                </div>
            </div>
            <a href="<%= request.getContextPath() %>/admin/medecins"
               class="inline-flex items-center gap-2 text-sm font-semibold text-slate-500 hover:text-slate-700 bg-slate-100 hover:bg-slate-200 px-4 py-2 rounded-xl transition-all">
                <i class="fas fa-arrow-left text-xs"></i>Retour à la liste
            </a>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-teal-200 text-sm font-medium mb-1">Administration</p>
                    <h2 class="display text-3xl font-semibold mb-2">Nouveau médecin</h2>
                    <p class="text-teal-200 text-sm">Remplissez le formulaire pour enregistrer un nouveau médecin.</p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;background:rgba(94,234,212,.12);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <%if(error!=null){%>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i><%=error%>
            </div>
            <%}%>
            <%if(success!=null){%>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i><%=success%>
            </div>
            <%}%>

            <div class="max-w-2xl fade-up d1">
                <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                    <div class="px-6 py-5 border-b border-slate-100 flex items-center gap-3">
                        <div class="w-8 h-8 rounded-xl bg-teal-50 flex items-center justify-center">
                            <i class="fas fa-user-doctor text-teal-600 text-sm"></i>
                        </div>
                        <h3 class="font-bold text-slate-700">Informations du médecin</h3>
                    </div>
                    <div class="p-6">
                        <form action="<%= request.getContextPath() %>/admin/add-medecin" method="post" class="space-y-5">
                            <input type="hidden" name="action" value="insert">

                            <div class="grid grid-cols-2 gap-5">
                                <div>
                                    <label class="field-label">ID Médecin</label>
                                    <div class="field-icon-wrap">
                                        <i class="fas fa-id-badge field-icon"></i>
                                        <input type="text" name="idmed" required placeholder="Ex: MED001" class="field field-with-icon">
                                    </div>
                                </div>
                                <div>
                                    <label class="field-label">Nom complet</label>
                                    <div class="field-icon-wrap">
                                        <i class="fas fa-user field-icon"></i>
                                        <input type="text" name="nommed" required placeholder="Nom du médecin" class="field field-with-icon">
                                    </div>
                                </div>
                            </div>

                            <div>
                                <label class="field-label">Email</label>
                                <div class="field-icon-wrap">
                                    <i class="fas fa-envelope field-icon"></i>
                                    <input type="email" name="email" required placeholder="email@doccare.mg" class="field field-with-icon">
                                </div>
                            </div>

                            <div>
                                <label class="field-label">Mot de passe</label>
                                <div class="field-icon-wrap">
                                    <i class="fas fa-lock field-icon"></i>
                                    <input type="password" name="password" required placeholder="Mot de passe" class="field field-with-icon">
                                </div>
                            </div>

                            <div>
                                <label class="field-label">Spécialité</label>
                                <div class="field-icon-wrap">
                                    <i class="fas fa-stethoscope field-icon"></i>
                                    <input type="text" name="specialite" required placeholder="Ex: Cardiologie" class="field field-with-icon">
                                </div>
                            </div>

                            <div class="grid grid-cols-2 gap-5">
                                <div>
                                    <label class="field-label">Taux horaire (Ar)</label>
                                    <div class="field-icon-wrap">
                                        <i class="fas fa-money-bill field-icon"></i>
                                        <input type="number" name="tauxHoraire" required placeholder="Ex: 50000" class="field field-with-icon">
                                    </div>
                                </div>
                                <div>
                                    <label class="field-label">Lieu</label>
                                    <div class="field-icon-wrap">
                                        <i class="fas fa-location-dot field-icon"></i>
                                        <input type="text" name="lieu" required placeholder="Ex: Antananarivo" class="field field-with-icon">
                                    </div>
                                </div>
                            </div>

                            <div class="flex gap-3 pt-3">
                                <button type="submit" class="submit-btn">
                                    <i class="fas fa-save mr-2"></i>Enregistrer le médecin
                                </button>
                                <a href="<%= request.getContextPath() %>/admin/medecins"
                                   class="inline-flex items-center gap-2 px-6 py-3 rounded-xl border-2 border-slate-200 text-slate-600 font-semibold text-sm hover:bg-slate-50 transition-all">
                                    Annuler
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>