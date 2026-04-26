<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.rdzmedical.model.User"%>
<%@page import="com.rdzmedical.model.Medecin"%>
<%
    HttpSession sess=request.getSession(false);
    if(sess==null){response.sendRedirect(request.getContextPath()+"/login.jsp");return;}
    User currentUser=(User)sess.getAttribute("user");
    String role=(String)sess.getAttribute("role");
    if(currentUser==null||!"MEDECIN".equalsIgnoreCase(role)){response.sendRedirect(request.getContextPath()+"/login.jsp");return;}
    Medecin medecin=(Medecin)request.getAttribute("medecin");
    String error=(String)request.getAttribute("error");
    String success=(String)request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <title>Disponibilités — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        *{font-family:'DM Sans',sans-serif;box-sizing:border-box;}
        body{background:#f0f4f8;}
        .display{font-family:'Playfair Display',serif;}
        .sidebar-gradient{background:linear-gradient(180deg,#0f172a 0%,#1e293b 100%);}
        .nav-link{transition:all .2s;} .nav-link:hover .icon-box{transform:scale(1.08);}
        ::-webkit-scrollbar{width:3px;} ::-webkit-scrollbar-thumb{background:#334155;border-radius:4px;}
        .hero{background:linear-gradient(135deg,#064e3b 0%,#065f46 50%,#0f766e 100%);border-radius:24px;position:relative;overflow:hidden;}
        .hero::before{content:'';position:absolute;inset:0;background:radial-gradient(ellipse at 80% 50%,rgba(52,211,153,.2) 0%,transparent 60%);}
        .field-label{display:block;font-size:11px;font-weight:700;letter-spacing:.06em;text-transform:uppercase;color:#64748b;margin-bottom:8px;}
        .field{width:100%;padding:12px 16px;border:1.5px solid #e2e8f0;border-radius:12px;font-size:14px;color:#0f172a;background:#f8fafc;outline:none;transition:all .2s;font-family:'DM Sans',sans-serif;}
        .field:focus{border-color:#059669;box-shadow:0 0 0 3px rgba(5,150,105,.12);background:#fff;}
        .field-icon-wrap{position:relative;}
        .field-icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#94a3b8;font-size:13px;pointer-events:none;}
        .field-with-icon{padding-left:40px;}
        .day-chip{padding:9px 18px;border-radius:11px;border:1.5px solid #e2e8f0;background:#f8fafc;color:#64748b;font-size:13px;font-weight:600;cursor:pointer;transition:all .2s;font-family:'DM Sans',sans-serif;}
        .day-chip.selected,.day-chip:hover{border-color:#059669;background:#ecfdf5;color:#059669;transform:scale(1.02);}
        .submit-btn{width:100%;padding:14px;background:linear-gradient(135deg,#059669,#0d9488);color:#fff;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;border:none;border-radius:14px;cursor:pointer;transition:all .2s;box-shadow:0 4px 15px rgba(5,150,105,.3);}
        .submit-btn:hover{transform:translateY(-2px);box-shadow:0 8px 25px rgba(5,150,105,.35);}
        @keyframes fadeUp{from{opacity:0;transform:translateY(12px)}to{opacity:1;transform:translateY(0)}}
        .fade-up{animation:fadeUp .45s ease both;}
        .d1{animation-delay:.1s} .d2{animation-delay:.2s}
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-emerald-50 flex items-center justify-center">
                    <i class="fas fa-circle-check text-emerald-600"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">Espace Médecin</div>
                    <h1 class="text-lg font-bold text-slate-800">Mes disponibilités</h1>
                </div>
            </div>
            <span class="bg-emerald-50 text-emerald-700 text-xs font-bold px-4 py-2 rounded-full border border-emerald-100">
                <i class="fas fa-user-doctor mr-1"></i>Médecin
            </span>
        </header>

        <div class="p-8 flex-1">

            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-emerald-200 text-sm font-medium mb-1">Gestion du planning</p>
                    <h2 class="display text-3xl font-semibold mb-2">Vos disponibilités</h2>
                    <p class="text-emerald-200 text-sm max-w-lg">Définissez vos créneaux pour que vos patients puissent prendre rendez-vous facilement.</p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;background:rgba(52,211,153,.12);border-radius:50%;filter:blur(45px)"></div>
            </div>

            <%if(error!=null){%>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i> <%=error%>
            </div>
            <%}%>
            <%if(success!=null){%>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i> <%=success%>
            </div>
            <%}%>

            <div class="grid gap-6" style="grid-template-columns:1fr 380px;">

                <!-- FORM — action corrigée vers /disponibilites -->
                <div class="fade-up d1">
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden">
                        <div class="px-6 py-5 border-b border-slate-100 flex items-center gap-3">
                            <div class="w-8 h-8 rounded-xl bg-emerald-50 flex items-center justify-center">
                                <i class="fas fa-plus text-emerald-600 text-sm"></i>
                            </div>
                            <h3 class="font-bold text-slate-700">Ajouter un créneau horaire</h3>
                        </div>
                        <div class="p-6">
                            <%-- ACTION CORRIGÉE : /disponibilites (et non /horaires) --%>
                            <form action="<%=request.getContextPath()%>/disponibilites" method="post">

                                <div class="mb-5">
                                    <label class="field-label">ID Médecin</label>
                                    <div class="field-icon-wrap">
                                        <i class="fas fa-id-badge field-icon"></i>
                                        <input type="text" name="idmed" required
                                               value="<%=medecin!=null?medecin.getIdmed():""%>"
                                               placeholder="Ex: MED001"
                                               class="field field-with-icon"
                                               <%=medecin!=null?"readonly":""%>>
                                    </div>
                                </div>

                                <div class="mb-5">
                                    <label class="field-label">Jour de la semaine</label>
                                    <div class="flex flex-wrap gap-2 mb-2">
                                        <%String[]jours={"Lundi","Mardi","Mercredi","Jeudi","Vendredi","Samedi","Dimanche"};
                                          for(String j:jours){%>
                                        <button type="button" class="day-chip" onclick="selectDay(this,'<%=j%>')"><%=j%></button>
                                        <%}%>
                                    </div>
                                    <input type="hidden" name="jour" id="jourInput">
                                    <p id="jourMsg" class="text-xs text-slate-400 mt-1">Cliquez sur un jour pour le sélectionner</p>
                                </div>

                                <div class="grid grid-cols-2 gap-4 mb-6">
                                    <div>
                                        <label class="field-label">Heure de début</label>
                                        <div class="field-icon-wrap">
                                            <i class="fas fa-play field-icon" style="font-size:9px"></i>
                                            <input type="time" name="heureDebut" required class="field field-with-icon">
                                        </div>
                                    </div>
                                    <div>
                                        <label class="field-label">Heure de fin</label>
                                        <div class="field-icon-wrap">
                                            <i class="fas fa-stop field-icon" style="font-size:9px"></i>
                                            <input type="time" name="heureFin" required class="field field-with-icon">
                                        </div>
                                    </div>
                                </div>

                                <button type="submit" class="submit-btn" onclick="return validateForm()">
                                    <i class="fas fa-save mr-2"></i>Enregistrer ce créneau
                                </button>
                            </form>
                        </div>
                    </div>
                </div>

                <!-- Side cards -->
                <div class="flex flex-col gap-5 fade-up d2">
                    <div class="bg-gradient-to-br from-emerald-600 to-teal-600 rounded-2xl p-6 text-white">
                        <div class="w-10 h-10 rounded-xl bg-white/20 flex items-center justify-center mb-4">
                            <i class="fas fa-circle-info text-white"></i>
                        </div>
                        <h4 class="font-bold mb-2">Comment ça marche ?</h4>
                        <p class="text-emerald-100 text-sm leading-relaxed">Les créneaux enregistrés seront affichés aux patients lors de la prise de rendez-vous. Vous pouvez définir plusieurs créneaux par jour.</p>
                    </div>
                    <div class="bg-white rounded-2xl border border-slate-100 shadow-sm p-6">
                        <h4 class="font-bold text-slate-700 mb-4 flex items-center gap-2">
                            <i class="fas fa-lightbulb text-amber-400 text-sm"></i>Conseils pratiques
                        </h4>
                        <ul class="space-y-3">
                            <%String[]tips={"Ajoutez plusieurs créneaux pour plus de disponibilité.","Prévoyez 30 min entre chaque consultation.","Mettez à jour régulièrement vos créneaux."};
                              for(String t:tips){%>
                            <li class="flex items-start gap-2.5 text-sm text-slate-600">
                                <span class="w-5 h-5 rounded-full bg-emerald-50 flex items-center justify-center flex-shrink-0 mt-0.5">
                                    <i class="fas fa-check text-emerald-500" style="font-size:9px"></i>
                                </span><%=t%>
                            </li>
                            <%}%>
                        </ul>
                    </div>
                    <a href="<%=request.getContextPath()%>/mesRdvMedecin"
                       class="bg-blue-50 border border-blue-100 rounded-2xl p-5 flex items-center gap-4 hover:bg-blue-100 transition-all">
                        <div class="w-10 h-10 rounded-xl bg-blue-100 flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-calendar-days text-blue-500"></i>
                        </div>
                        <div>
                            <div class="text-sm font-bold text-blue-800">Voir mes RDV</div>
                            <div class="text-xs text-blue-500 font-medium">Consulter la liste →</div>
                        </div>
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
function selectDay(btn,jour){
    document.querySelectorAll('.day-chip').forEach(c=>c.classList.remove('selected'));
    btn.classList.add('selected');
    document.getElementById('jourInput').value=jour;
    document.getElementById('jourMsg').textContent='Jour sélectionné : '+jour;
    document.getElementById('jourMsg').className='text-xs text-emerald-600 font-semibold mt-1';
}
function validateForm(){
    if(!document.getElementById('jourInput').value){
        alert('Veuillez sélectionner un jour.');
        return false;
    }
    return true;
}
</script>
</body>
</html>