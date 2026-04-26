<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.rdzmedical.model.RendezVous"%>
<%@page import="com.rdzmedical.model.User"%>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    User currentUser = (User) sess.getAttribute("user");
    String role = (String) sess.getAttribute("role");
    if (currentUser == null) { response.sendRedirect(request.getContextPath() + "/login.jsp"); return; }
    List<RendezVous> rdvs   = (List<RendezVous>) request.getAttribute("listeRDV");
    String error   = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
    String actionUrl = "MEDECIN".equalsIgnoreCase(role)
        ? request.getContextPath() + "/annulationMedecin"
        : request.getContextPath() + "/annulation";
    boolean isMedecin = "MEDECIN".equalsIgnoreCase(role);
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width,initial-scale=1.0">
    <title>Annuler un RDV — DocCare</title>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:opsz,wght@9..40,300;9..40,400;9..40,500;9..40,600;9..40,700&family=Playfair+Display:wght@600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        * { font-family: 'DM Sans', sans-serif; box-sizing: border-box; }
        body { background: #f0f4f8; }
        .display { font-family: 'Playfair Display', serif; }
        .hero { background: linear-gradient(135deg, #450a0a 0%, #7f1d1d 50%, #991b1b 100%);
                border-radius: 24px; position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; inset: 0;
                        background: radial-gradient(ellipse at 75% 50%, rgba(252,165,165,.15) 0%, transparent 60%); }
        .rdv-table { width: 100%; border-collapse: separate; border-spacing: 0; }
        .rdv-table thead th { background: #f8fafc; font-size: 10px; font-weight: 700;
                              letter-spacing: .07em; text-transform: uppercase; color: #94a3b8;
                              padding: 14px 22px; text-align: left; }
        .rdv-table tbody tr { border-bottom: 1px solid #f1f5f9; transition: background .15s; }
        .rdv-table tbody tr:hover { background: #fef9f9; }
        .rdv-table tbody td { padding: 16px 22px; }
        .pill { display: inline-flex; align-items: center; gap: 5px; font-size: 11px;
                font-weight: 700; padding: 4px 12px; border-radius: 999px; }
        .pill-green  { background: #d1fae5; color: #065f46; }
        .pill-red    { background: #fee2e2; color: #991b1b; }
        .pill-amber  { background: #fef3c7; color: #92400e; }
        .cancel-btn  { display: inline-flex; align-items: center; gap: 5px; font-size: 11px;
                       font-weight: 700; padding: 7px 14px; border-radius: 9px;
                       background: #fef2f2; color: #dc2626; border: 1.5px solid #fecaca;
                       cursor: pointer; transition: all .15s; font-family: 'DM Sans', sans-serif; }
        .cancel-btn:hover { background: #fee2e2; border-color: #fca5a5; transform: scale(1.02); }
        .confirm-btn { display: inline-flex; align-items: center; gap: 5px; font-size: 11px;
                       font-weight: 700; padding: 7px 14px; border-radius: 9px;
                       background: #f0fdf4; color: #15803d; border: 1.5px solid #bbf7d0;
                       cursor: pointer; transition: all .15s; font-family: 'DM Sans', sans-serif; }
        .confirm-btn:hover { background: #dcfce7; border-color: #86efac; transform: scale(1.02); }
        .modal-overlay { display: none; position: fixed; inset: 0;
                         background: rgba(15,23,42,.65); backdrop-filter: blur(5px);
                         z-index: 200; align-items: center; justify-content: center; }
        .modal-overlay.open { display: flex; }
        .modal-box { background: #fff; border-radius: 24px; padding: 36px; max-width: 420px;
                     width: 90%; box-shadow: 0 30px 70px rgba(0,0,0,.2);
                     animation: popIn .28s cubic-bezier(.34,1.56,.64,1) both; }
        @keyframes popIn  { from { opacity: 0; transform: scale(.82) } to { opacity: 1; transform: scale(1) } }
        @keyframes fadeUp { from { opacity: 0; transform: translateY(12px) } to { opacity: 1; transform: translateY(0) } }
        .fade-up { animation: fadeUp .45s ease both; }
        .d1 { animation-delay: .1s }
    </style>
</head>
<body class="min-h-screen">
<div class="flex min-h-screen">

    <%@ include file="/WEB-INF/jsp/nav.jsp" %>

    <div class="ml-64 flex-1 flex flex-col min-h-screen">

        <!-- Header -->
        <header class="bg-white/95 backdrop-blur border-b border-slate-100 px-8 py-4 flex items-center justify-between sticky top-0 z-10">
            <div class="flex items-center gap-3">
                <div class="w-10 h-10 rounded-2xl bg-red-50 flex items-center justify-center">
                    <i class="fas fa-calendar-xmark text-red-500"></i>
                </div>
                <div>
                    <div class="text-[10px] font-bold text-slate-400 uppercase tracking-widest">
                        <%= isMedecin ? "Espace Médecin" : "Espace Patient" %>
                    </div>
                    <h1 class="text-lg font-bold text-slate-800">
                        <%= isMedecin ? "Gérer les rendez-vous" : "Annuler un rendez-vous" %>
                    </h1>
                </div>
            </div>
            <span class="bg-red-50 text-red-600 text-xs font-bold px-4 py-2 rounded-full border border-red-100">
                <i class="fas fa-calendar-xmark mr-1"></i>Gestion RDV
            </span>
        </header>

        <div class="p-8 flex-1">

            <!-- Hero -->
            <div class="hero p-7 mb-8 text-white fade-up">
                <div class="relative z-10">
                    <p class="text-red-200 text-sm font-medium mb-1">Gestion des rendez-vous</p>
                    <h2 class="display text-3xl font-semibold mb-2">
                        <%= isMedecin ? "Confirmer ou annuler" : "Annuler un rendez-vous" %>
                    </h2>
                    <p class="text-red-200 text-sm">
                        <%= isMedecin
                            ? "Confirmez ou annulez les rendez-vous de vos patients. Un email leur sera automatiquement envoyé."
                            : "Seuls les rendez-vous non annulés peuvent être annulés. Cette action est définitive." %>
                    </p>
                </div>
                <div style="position:absolute;right:-20px;bottom:-30px;width:200px;height:200px;
                            background:rgba(248,113,113,.12);border-radius:50%;filter:blur(50px)"></div>
            </div>

            <!-- Messages -->
            <% if (error != null) { %>
            <div class="flex items-center gap-3 bg-red-50 border border-red-200 text-red-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-exclamation-circle text-red-400"></i> <%= error %>
            </div>
            <% } %>
            <% if (success != null) { %>
            <div class="flex items-center gap-3 bg-emerald-50 border border-emerald-200 text-emerald-700 px-5 py-4 rounded-2xl mb-6 text-sm font-semibold fade-up">
                <i class="fas fa-check-circle text-emerald-500"></i> <%= success %>
            </div>
            <% } %>

            <!-- Tableau -->
            <div class="bg-white rounded-2xl border border-slate-100 shadow-sm overflow-hidden fade-up d1">
                <div class="px-6 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div class="flex items-center gap-3">
                        <div class="w-8 h-8 rounded-xl bg-red-50 flex items-center justify-center">
                            <i class="fas fa-list text-red-400 text-sm"></i>
                        </div>
                        <h3 class="font-bold text-slate-700">Vos rendez-vous</h3>
                    </div>
                    <% if (rdvs != null) { %>
                    <span class="bg-slate-100 text-slate-600 text-xs font-bold px-3 py-1 rounded-full">
                        <%= rdvs.size() %> RDV
                    </span>
                    <% } %>
                </div>

                <div class="overflow-x-auto">
                <table class="rdv-table">
                    <thead><tr>
                        <th>ID RDV</th>
                        <th><%= isMedecin ? "Patient" : "Médecin" %></th>
                        <th>Spécialité</th>
                        <th>Date & Heure</th>
                        <th>Statut</th>
                        <th>Action</th>
                    </tr></thead>
                    <tbody>
                    <% if (rdvs == null || rdvs.isEmpty()) { %>
                        <tr><td colspan="6" class="text-center py-20">
                            <div class="w-16 h-16 rounded-2xl bg-slate-50 flex items-center justify-center mx-auto mb-3">
                                <i class="fas fa-calendar-check text-2xl text-slate-200"></i>
                            </div>
                            <p class="text-sm font-bold text-slate-400">Aucun rendez-vous</p>
                            <p class="text-xs text-slate-300 mt-1">Aucun RDV à traiter pour le moment</p>
                        </td></tr>
                    <% } else { for (RendezVous r : rdvs) {
                        String st  = r.getStatut();
                        String pc  = "CONFIRME".equals(st) ? "pill-green"
                                   : "ANNULE".equals(st)   ? "pill-red"
                                   : "pill-amber";
                        String nom = isMedecin ? r.getNomPatient() : r.getNomMedecin();
                    %>
                        <tr>
                            <td>
                                <span class="font-mono text-xs bg-slate-100 text-slate-500 px-2.5 py-1.5 rounded-lg">
                                    #<%= r.getIdrdv() %>
                                </span>
                            </td>
                            <td>
                                <div class="flex items-center gap-3">
                                    <div class="w-9 h-9 rounded-full bg-gradient-to-br from-red-100 to-rose-200
                                                flex items-center justify-center text-red-700 font-bold text-sm flex-shrink-0">
                                        <%= nom != null ? nom.substring(0, 1).toUpperCase() : "?" %>
                                    </div>
                                    <span class="font-semibold text-slate-800 text-sm"><%= nom != null ? nom : "—" %></span>
                                </div>
                            </td>
                            <td><span class="text-slate-500 text-sm"><%= r.getSpecialite() != null ? r.getSpecialite() : "—" %></span></td>
                            <td>
                                <div class="flex items-center gap-2">
                                    <div class="w-7 h-7 rounded-lg bg-slate-50 flex items-center justify-center">
                                        <i class="fas fa-clock text-slate-400 text-xs"></i>
                                    </div>
                                    <span class="text-sm text-slate-600 font-medium"><%= r.getDateRdv() %></span>
                                </div>
                            </td>
                            <td><span class="pill <%= pc %>"><%= st %></span></td>
                            <td>
                                <% if (!"ANNULE".equals(st)) { %>
                                <div class="flex items-center gap-2">

                                    <%-- Bouton Annuler (tous rôles) --%>
                                    <button type="button"
                                            onclick="openModal('<%= r.getIdrdv() %>', 'annuler')"
                                            class="cancel-btn">
                                        <i class="fas fa-xmark"></i> Annuler
                                    </button>

                                    <%-- Bouton Confirmer (médecin seulement, si EN_ATTENTE) --%>
                                    <% if (isMedecin && !"CONFIRME".equals(st)) { %>
                                    <button type="button"
                                            onclick="openModal('<%= r.getIdrdv() %>', 'confirmer')"
                                            class="confirm-btn">
                                        <i class="fas fa-check"></i> Confirmer
                                    </button>
                                    <% } %>

                                </div>
                                <% } else { %>
                                <span class="text-xs text-slate-300 italic">Déjà annulé</span>
                                <% } %>
                            </td>
                        </tr>
                    <% } } %>
                    </tbody>
                </table>
                </div>
            </div>

        </div>
    </div>
</div>

<!-- MODAL adaptatif annulation / confirmation -->
<div class="modal-overlay" id="confirmModal">
    <div class="modal-box">
        <div class="w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-5"
             id="modalIconWrap" style="background:#fee2e2">
            <i id="modalIcon" class="fas fa-triangle-exclamation text-red-500 text-2xl"></i>
        </div>
        <h3 class="text-xl font-bold text-slate-800 text-center mb-2" id="modalTitle">
            Confirmer l'annulation
        </h3>
        <p class="text-sm text-slate-500 text-center mb-7 leading-relaxed">
            Êtes-vous sûr pour le RDV
            <strong id="modalRdvId" class="text-slate-700"></strong> ?<br>
            <span id="modalWarning" class="text-red-500 font-semibold">Cette action est irréversible.</span>
        </p>
        <div class="flex gap-3">
            <button onclick="closeModal()"
                    class="flex-1 py-3 rounded-xl font-semibold text-sm border-2 border-slate-200
                           text-slate-600 hover:bg-slate-50 transition-all">
                <i class="fas fa-arrow-left mr-1"></i> Retour
            </button>
            <form id="actionForm" action="<%= actionUrl %>" method="post" style="flex:1">
                <input type="hidden" name="idrdv"  id="modalIdrdv">
                <input type="hidden" name="action" id="modalAction">
                <button type="submit" id="modalSubmitBtn"
                        class="w-full py-3 rounded-xl font-bold text-sm text-white transition-all
                               shadow-lg bg-gradient-to-r from-red-500 to-rose-600 shadow-red-500/25">
                    <i class="fas fa-xmark mr-1" id="modalBtnIcon"></i>
                    <span id="modalBtnText">Oui, annuler</span>
                </button>
            </form>
        </div>
    </div>
</div>

<script>
function openModal(id, action) {
    const isConfirm = (action === 'confirmer');

    document.getElementById('modalRdvId').textContent  = '#' + id;
    document.getElementById('modalIdrdv').value        = id;
    document.getElementById('modalAction').value       = action;

    // Icône
    document.getElementById('modalIconWrap').style.background = isConfirm ? '#d1fae5' : '#fee2e2';
    document.getElementById('modalIcon').className =
        isConfirm ? 'fas fa-check text-emerald-500 text-2xl'
                  : 'fas fa-triangle-exclamation text-red-500 text-2xl';

    // Titre & texte
    document.getElementById('modalTitle').textContent =
        isConfirm ? 'Confirmer le rendez-vous' : 'Annuler le rendez-vous';
    document.getElementById('modalWarning').textContent =
        isConfirm ? 'Un email de confirmation sera envoyé au patient.'
                  : 'Un email d\'annulation sera envoyé au patient.';
    document.getElementById('modalWarning').className =
        isConfirm ? 'text-emerald-600 font-semibold' : 'text-red-500 font-semibold';

    // Bouton
    document.getElementById('modalBtnText').textContent =
        isConfirm ? 'Oui, confirmer' : 'Oui, annuler';
    document.getElementById('modalBtnIcon').className =
        isConfirm ? 'fas fa-check mr-1' : 'fas fa-xmark mr-1';
    document.getElementById('modalSubmitBtn').className =
        'w-full py-3 rounded-xl font-bold text-sm text-white transition-all shadow-lg ' +
        (isConfirm
            ? 'bg-gradient-to-r from-emerald-500 to-green-600 shadow-emerald-500/25'
            : 'bg-gradient-to-r from-red-500 to-rose-600 shadow-red-500/25');

    document.getElementById('confirmModal').classList.add('open');
}

function closeModal() {
    document.getElementById('confirmModal').classList.remove('open');
}

document.getElementById('confirmModal').addEventListener('click', function(e) {
    if (e.target === this) closeModal();
});
</script>
</body>
</html>