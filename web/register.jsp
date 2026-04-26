<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
    String roleParam = request.getParameter("role");
    if(roleParam == null) roleParam = "patient";
    if (session.getAttribute("user") != null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inscription — DocCare</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Sora', sans-serif; box-sizing: border-box; }
        body { margin: 0; min-height: 100vh; display: flex; background: #f0f4f8; }
        .left-panel { width: 42%; position: relative; overflow: hidden; display: flex; flex-direction: column; justify-content: flex-end; }
        .left-panel img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; filter: brightness(0.5) saturate(1.2); }
        .left-overlay { position: absolute; inset: 0; background: linear-gradient(160deg, rgba(15,23,42,0.25) 0%, rgba(16,185,129,0.5) 100%); }
        .left-content { position: relative; z-index: 2; padding: 44px; }
        .badge { display: inline-flex; align-items: center; gap: 8px; background: rgba(255,255,255,0.15); backdrop-filter: blur(12px); border: 1px solid rgba(255,255,255,0.25); color: white; font-size: 11px; font-weight: 600; padding: 5px 13px; border-radius: 999px; margin-bottom: 18px; letter-spacing: 0.06em; text-transform: uppercase; }
        .left-content h2 { color: white; font-size: 30px; font-weight: 800; line-height: 1.2; margin: 0 0 12px; }
        .left-content p { color: rgba(255,255,255,0.65); font-size: 14px; line-height: 1.65; margin: 0 0 28px; }
        .features { display: flex; flex-direction: column; gap: 12px; }
        .feat { display: flex; align-items: center; gap: 12px; color: rgba(255,255,255,0.85); font-size: 13px; }
        .feat-icon { width: 32px; height: 32px; border-radius: 8px; background: rgba(255,255,255,0.15); border: 1px solid rgba(255,255,255,0.2); display: flex; align-items: center; justify-content: center; font-size: 13px; color: white; flex-shrink: 0; }
        .right-panel { width: 58%; display: flex; align-items: center; justify-content: center; padding: 36px 48px; background: white; overflow-y: auto; }
        .form-wrap { width: 100%; max-width: 480px; }
        .logo-row { display: flex; align-items: center; gap: 12px; margin-bottom: 28px; }
        .logo-icon { width: 40px; height: 40px; border-radius: 11px; background: linear-gradient(135deg, #059669, #2563eb); display: flex; align-items: center; justify-content: center; color: white; font-size: 16px; box-shadow: 0 4px 14px rgba(5,150,105,0.3); }
        .logo-name { font-size: 20px; font-weight: 800; color: #0f172a; }
        .logo-name span { color: #059669; }
        .form-title { font-size: 22px; font-weight: 700; color: #0f172a; margin: 0 0 3px; }
        .form-sub { font-size: 13px; color: #64748b; margin: 0 0 24px; }
        .tabs { display: flex; background: #f1f5f9; border-radius: 10px; padding: 4px; margin-bottom: 20px; gap: 4px; }
        .tab { flex: 1; padding: 8px 0; border-radius: 7px; font-size: 13px; font-weight: 600; cursor: pointer; border: none; background: transparent; color: #64748b; transition: all 0.2s; }
        .tab.active { background: white; color: #059669; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
        .grid2 { display: grid; grid-template-columns: 1fr 1fr; gap: 0 16px; }
        .col-span-2 { grid-column: span 2; }
        .section-sep { grid-column: span 2; display: flex; align-items: center; gap: 10px; margin: 6px 0 2px; }
        .section-sep span { font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.07em; color: #94a3b8; white-space: nowrap; }
        .section-sep::before, .section-sep::after { content: ''; flex: 1; height: 1px; background: #e2e8f0; }
        .field-label { display: block; font-size: 11.5px; font-weight: 600; color: #374151; margin-bottom: 5px; letter-spacing: 0.03em; }
        .input-wrap { position: relative; margin-bottom: 14px; }
        .input-icon { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #9ca3af; font-size: 12px; pointer-events: none; }
        .field { width: 100%; padding: 10px 12px 10px 34px; border: 1.5px solid #e2e8f0; border-radius: 9px; font-size: 13.5px; color: #0f172a; background: #f8fafc; outline: none; transition: border 0.2s, box-shadow 0.2s; font-family: 'Sora', sans-serif; }
        .field:focus { border-color: #059669; box-shadow: 0 0 0 3px rgba(5,150,105,0.1); background: white; }
        .field::placeholder { color: #94a3b8; }
        select.field option { background: white; color: #0f172a; }
        .eye-btn { position: absolute; right: 12px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: #9ca3af; font-size: 13px; padding: 0; }
        .error-box { display: flex; align-items: center; gap: 10px; background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 10px 14px; border-radius: 10px; font-size: 13px; margin-bottom: 16px; grid-column: span 2; }
        .success-box { display: flex; align-items: center; gap: 10px; background: #f0fdf4; border: 1px solid #bbf7d0; color: #16a34a; padding: 10px 14px; border-radius: 10px; font-size: 13px; margin-bottom: 16px; grid-column: span 2; }
        .pwd-err { color: #ef4444; font-size: 11px; margin-top: -10px; margin-bottom: 10px; display: none; }
        .btn { width: 100%; padding: 12px; border-radius: 10px; font-weight: 700; font-size: 15px; border: none; cursor: pointer; background: linear-gradient(135deg, #059669, #2563eb); color: white; transition: opacity 0.2s, transform 0.15s; font-family: 'Sora', sans-serif; }
        .btn:hover { opacity: 0.9; transform: translateY(-1px); box-shadow: 0 6px 20px rgba(5,150,105,0.25); }
        .divider { display: flex; align-items: center; gap: 12px; margin: 18px 0; color: #cbd5e1; font-size: 12px; }
        .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: #e2e8f0; }
        .signin-link { text-align: center; font-size: 13px; color: #64748b; }
        .signin-link a { color: #059669; font-weight: 600; text-decoration: none; margin-left: 4px; }
        .signin-link a:hover { text-decoration: underline; }
        .section-block { display: none; }
        .section-block.visible { display: contents; }
        @media (max-width: 900px) { .left-panel { display: none; } .right-panel { width: 100%; padding: 28px 20px; } .grid2 { grid-template-columns: 1fr; } .col-span-2, .section-sep, .error-box, .success-box { grid-column: span 1; } }
    </style>
</head>
<body>

<div class="left-panel">
    <img src="https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=900&q=80&fit=crop" alt="DocCare inscription">
    <div class="left-overlay"></div>
    <div class="left-content">
        <div class="badge"><i class="fas fa-leaf"></i> Rejoignez-nous</div>
        <h2>Votre santé mérite le meilleur suivi.</h2>
        <p>Créez votre compte gratuitement et profitez de tous les services DocCare en quelques minutes.</p>
        <div class="features">
            <div class="feat"><div class="feat-icon"><i class="fas fa-calendar-check"></i></div><span>Prise de rendez-vous en ligne</span></div>
            <div class="feat"><div class="feat-icon"><i class="fas fa-file-medical"></i></div><span>Dossier médical sécurisé</span></div>
            <div class="feat"><div class="feat-icon"><i class="fas fa-comments"></i></div><span>Messagerie avec votre médecin</span></div>
            <div class="feat"><div class="feat-icon"><i class="fas fa-bell"></i></div><span>Rappels et notifications santé</span></div>
        </div>
    </div>
</div>

<div class="right-panel">
    <div class="form-wrap">
        <div class="logo-row">
            <div class="logo-icon"><i class="fas fa-heartbeat"></i></div>
            <div class="logo-name">Doc<span>Care</span></div>
        </div>
        <h1 class="form-title">Créer un compte ✨</h1>
        <p class="form-sub">Remplissez le formulaire pour commencer</p>
        <div class="tabs">
            <button type="button" class="tab <%= "medecin".equals(roleParam) ? "" : "active" %>" onclick="switchRole('patient')" id="tab-patient">
                <i class="fas fa-user" style="margin-right:5px"></i>Patient
            </button>
            <button type="button" class="tab <%= "medecin".equals(roleParam) ? "active" : "" %>" onclick="switchRole('medecin')" id="tab-medecin">
                <i class="fas fa-user-md" style="margin-right:5px"></i>Médecin
            </button>
        </div>
        <form action="register" method="post" id="registerForm">
            <input type="hidden" name="role" id="roleInput" value="<%= roleParam %>">
            <div class="grid2">
                <% if(error != null){ %><div class="error-box"><i class="fas fa-exclamation-circle"></i> <%= error %></div><% } %>
                <% if(success != null){ %><div class="success-box"><i class="fas fa-check-circle"></i> <%= success %></div><% } %>

                <div class="section-sep"><span>Informations générales</span></div>

                <div>
                    <label class="field-label">Identifiant</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fas fa-id-badge"></i></span>
                        <input type="text" name="id" class="field" placeholder="PAT001 ou MED001" required maxlength="20">
                    </div>
                </div>
                <div>
                    <label class="field-label">Nom complet</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fas fa-user"></i></span>
                        <input type="text" name="nom" class="field" placeholder="Votre nom" required maxlength="100">
                    </div>
                </div>
                <div class="col-span-2">
                    <label class="field-label">Adresse email</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fas fa-envelope"></i></span>
                        <input type="email" name="email" class="field" placeholder="exemple@mail.com" required>
                    </div>
                </div>
                <div>
                    <label class="field-label">Mot de passe</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fas fa-lock"></i></span>
                        <input type="password" name="password" id="pwd" class="field" placeholder="••••••••" required minlength="6" style="padding-right:34px">
                        <button type="button" class="eye-btn" onclick="togglePwd('pwd','eye1')"><i class="fas fa-eye" id="eye1"></i></button>
                    </div>
                </div>
                <div>
                    <label class="field-label">Confirmer</label>
                    <div class="input-wrap">
                        <span class="input-icon"><i class="fas fa-lock"></i></span>
                        <input type="password" name="confirmPassword" id="pwd2" class="field" placeholder="••••••••" required minlength="6" style="padding-right:34px">
                        <button type="button" class="eye-btn" onclick="togglePwd('pwd2','eye2')"><i class="fas fa-eye" id="eye2"></i></button>
                    </div>
                </div>
                <div class="col-span-2">
                    <p id="pwdError" class="pwd-err"><i class="fas fa-times-circle"></i> Les mots de passe ne correspondent pas</p>
                </div>

                <!-- PATIENT -->
                <div id="block-patient" class="section-block <%= "medecin".equals(roleParam) ? "" : "visible" %>">
                    <div class="section-sep"><span>Informations patient</span></div>
                    <div class="col-span-2">
                        <label class="field-label">Date de naissance</label>
                        <div class="input-wrap">
                            <span class="input-icon"><i class="fas fa-calendar"></i></span>
                            <input type="date" name="datenais" id="datenaisInput" class="field">
                        </div>
                    </div>
                </div>

                <!-- MÉDECIN -->
                <div id="block-medecin" class="section-block <%= "medecin".equals(roleParam) ? "visible" : "" %>">
                    <div class="section-sep"><span>Informations médecin</span></div>
                    <div class="col-span-2">
                        <label class="field-label">Spécialité</label>
                        <div class="input-wrap">
                            <span class="input-icon"><i class="fas fa-stethoscope"></i></span>
                            <select name="specialite" class="field">
                                <option value="">-- Choisir --</option>
                                <option>Généraliste</option><option>Cardiologue</option>
                                <option>Dermatologue</option><option>Pédiatre</option>
                                <option>Gynécologue</option><option>Ophtalmologue</option>
                                <option>Neurologue</option><option>Orthopédiste</option>
                                <option>Psychiatre</option><option>ORL</option>
                                <option>Radiologue</option><option>Urologue</option>
                                <option>Autre</option>
                            </select>
                        </div>
                    </div>
                    <div>
                        <label class="field-label">Taux horaire (Ar)</label>
                        <div class="input-wrap">
                            <span class="input-icon"><i class="fas fa-coins"></i></span>
                            <input type="number" name="taux_horaire" min="0" class="field" placeholder="25000">
                        </div>
                    </div>
                    <div>
                        <label class="field-label">Lieu / Cabinet</label>
                        <div class="input-wrap">
                            <span class="input-icon"><i class="fas fa-map-marker-alt"></i></span>
                            <input type="text" name="lieu" class="field" placeholder="Adresse">
                        </div>
                    </div>
                </div>

                <div class="col-span-2" style="margin-top:6px">
                    <button type="submit" class="btn" onclick="return validateForm()">
                        <i class="fas fa-user-plus" style="margin-right:8px"></i>Créer mon compte
                    </button>
                </div>
            </div>
        </form>
        <div class="divider">ou</div>
        <div class="signin-link">Déjà un compte ?<a href="login.jsp">Se connecter</a></div>
    </div>
</div>

<script>
    function switchRole(r) {
        document.getElementById('roleInput').value = r;
        document.getElementById('tab-patient').classList.toggle('active', r === 'patient');
        document.getElementById('tab-medecin').classList.toggle('active', r === 'medecin');
        const bp = document.getElementById('block-patient');
        const bm = document.getElementById('block-medecin');
        if (r === 'patient') {
            bp.classList.add('visible'); bm.classList.remove('visible');
            document.getElementById('datenaisInput').required = true;
            document.querySelector('[name="specialite"]').required = false;
        } else {
            bp.classList.remove('visible'); bm.classList.add('visible');
            document.getElementById('datenaisInput').required = false;
            document.querySelector('[name="specialite"]').required = true;
        }
    }
    function togglePwd(fid, eid) {
        const f = document.getElementById(fid);
        const i = document.getElementById(eid);
        f.type = f.type === 'password' ? 'text' : 'password';
        i.classList.toggle('fa-eye'); i.classList.toggle('fa-eye-slash');
    }
    function validateForm() {
        const ok = document.getElementById('pwd').value === document.getElementById('pwd2').value;
        document.getElementById('pwdError').style.display = ok ? 'none' : 'block';
        if (!ok) document.getElementById('pwd2').focus();
        return ok;
    }
    switchRole('<%= roleParam %>');
</script>
</body>
</html>