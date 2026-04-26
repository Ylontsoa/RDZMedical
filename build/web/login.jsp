<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String error        = (String) request.getAttribute("error");
    String roleParam    = request.getParameter("role");
    String successParam = request.getParameter("success");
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
    <title>Connexion — DocCare</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Sora', sans-serif; box-sizing: border-box; }
        body { margin: 0; min-height: 100vh; display: flex; background: #f0f4f8; }
        .left-panel { width: 52%; position: relative; overflow: hidden; display: flex; flex-direction: column; justify-content: flex-end; }
        .left-panel img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; filter: brightness(0.55) saturate(1.1); }
        .left-overlay { position: absolute; inset: 0; background: linear-gradient(160deg, rgba(15,23,42,0.3) 0%, rgba(37,99,235,0.55) 100%); }
        .left-content { position: relative; z-index: 2; padding: 48px; }
        .badge { display: inline-flex; align-items: center; gap: 8px; background: rgba(255,255,255,0.15); backdrop-filter: blur(12px); border: 1px solid rgba(255,255,255,0.25); color: white; font-size: 12px; font-weight: 600; padding: 6px 14px; border-radius: 999px; margin-bottom: 20px; letter-spacing: 0.05em; text-transform: uppercase; }
        .left-content h2 { color: white; font-size: 36px; font-weight: 800; line-height: 1.15; margin: 0 0 14px; }
        .left-content p { color: rgba(255,255,255,0.7); font-size: 15px; line-height: 1.6; margin: 0 0 32px; max-width: 380px; }
        .features { display: flex; flex-direction: column; gap: 12px; }
        .feat { display: flex; align-items: center; gap: 12px; color: rgba(255,255,255,0.88); font-size: 14px; }
        .feat-icon { width: 34px; height: 34px; border-radius: 9px; background: rgba(255,255,255,0.15); border: 1px solid rgba(255,255,255,0.2); display: flex; align-items: center; justify-content: center; font-size: 14px; color: white; flex-shrink: 0; }
        .right-panel { width: 48%; display: flex; align-items: center; justify-content: center; padding: 40px 48px; background: white; }
        .form-wrap { width: 100%; max-width: 380px; }
        .logo-row { display: flex; align-items: center; gap: 12px; margin-bottom: 36px; }
        .logo-icon { width: 44px; height: 44px; border-radius: 12px; background: linear-gradient(135deg, #2563eb, #6366f1); display: flex; align-items: center; justify-content: center; color: white; font-size: 18px; box-shadow: 0 4px 14px rgba(37,99,235,0.35); }
        .logo-name { font-size: 22px; font-weight: 800; color: #0f172a; }
        .logo-name span { color: #2563eb; }
        .form-title { font-size: 24px; font-weight: 700; color: #0f172a; margin: 0 0 4px; }
        .form-sub { font-size: 14px; color: #64748b; margin: 0 0 28px; }
        .tabs { display: flex; background: #f1f5f9; border-radius: 10px; padding: 4px; margin-bottom: 24px; gap: 4px; }
        .tab { flex: 1; padding: 8px 0; border-radius: 7px; font-size: 13px; font-weight: 600; cursor: pointer; border: none; background: transparent; color: #64748b; transition: all 0.2s; }
        .tab.active { background: white; color: #2563eb; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
        .field-label { display: block; font-size: 12px; font-weight: 600; color: #374151; margin-bottom: 6px; letter-spacing: 0.03em; }
        .input-wrap { position: relative; margin-bottom: 16px; }
        .input-icon { position: absolute; left: 13px; top: 50%; transform: translateY(-50%); color: #9ca3af; font-size: 13px; pointer-events: none; }
        .field { width: 100%; padding: 11px 12px 11px 38px; border: 1.5px solid #e2e8f0; border-radius: 10px; font-size: 14px; color: #0f172a; background: #f8fafc; outline: none; transition: border 0.2s, box-shadow 0.2s; font-family: 'Sora', sans-serif; }
        .field:focus { border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37,99,235,0.1); background: white; }
        .field::placeholder { color: #94a3b8; }
        .eye-btn { position: absolute; right: 13px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: #9ca3af; font-size: 13px; padding: 0; }
        .eye-btn:hover { color: #64748b; }
        .error-box { display: flex; align-items: center; gap: 10px; background: #fef2f2; border: 1px solid #fecaca; color: #dc2626; padding: 11px 14px; border-radius: 10px; font-size: 13px; margin-bottom: 18px; }
        .success-box { display: flex; align-items: flex-start; gap: 12px; background: #f0fdf4; border: 1px solid #86efac; color: #15803d; padding: 14px 16px; border-radius: 12px; font-size: 13px; margin-bottom: 20px; line-height: 1.5; }
        .success-box .s-icon { font-size: 18px; margin-top: 1px; flex-shrink: 0; }
        .success-box strong { display: block; font-size: 14px; font-weight: 700; margin-bottom: 2px; color: #15803d; }
        .btn { width: 100%; padding: 12px; border-radius: 10px; font-weight: 700; font-size: 15px; border: none; cursor: pointer; background: linear-gradient(135deg, #2563eb, #6366f1); color: white; transition: opacity 0.2s, transform 0.15s; margin-top: 4px; font-family: 'Sora', sans-serif; letter-spacing: 0.02em; }
        .btn:hover { opacity: 0.9; transform: translateY(-1px); box-shadow: 0 6px 20px rgba(37,99,235,0.3); }
        .divider { display: flex; align-items: center; gap: 12px; margin: 22px 0; color: #cbd5e1; font-size: 12px; }
        .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: #e2e8f0; }
        .signup-link { text-align: center; font-size: 13px; color: #64748b; }
        .signup-link a { color: #2563eb; font-weight: 600; text-decoration: none; margin-left: 4px; }
        .signup-link a:hover { text-decoration: underline; }
        @media (max-width: 768px) { .left-panel { display: none; } .right-panel { width: 100%; padding: 32px 24px; } }
    </style>
</head>
<body>

<div class="left-panel">
    <img src="https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?w=1200&q=80&fit=crop" alt="Médecin DocCare">
    <div class="left-overlay"></div>
    <div class="left-content">
        <div class="badge"><i class="fas fa-shield-alt"></i> Plateforme certifiée</div>
        <h2>La santé,<br>à portée de clic.</h2>
        <p>Accédez à vos consultations, ordonnances et résultats d'analyses en toute sécurité depuis n'importe où.</p>
        <div class="features">
            <div class="feat"><div class="feat-icon"><i class="fas fa-user-md"></i></div>Médecins qualifiés &amp; certifiés</div>
            <div class="feat"><div class="feat-icon"><i class="fas fa-users"></i></div>Communauté de patients active</div>
            <div class="feat"><div class="feat-icon"><i class="fas fa-star"></i></div>Satisfaction patients élevée</div>
        </div>
    </div>
</div>

<div class="right-panel">
    <div class="form-wrap">
        <div class="logo-row">
            <div class="logo-icon"><i class="fas fa-heartbeat"></i></div>
            <div class="logo-name">Doc<span>Care</span></div>
        </div>
        <h1 class="form-title">Bon retour 👋</h1>
        <p class="form-sub">Connectez-vous à votre espace personnel</p>

        <div class="tabs">
            <button class="tab <%= "medecin".equals(roleParam) ? "" : "active" %>"
                    onclick="setRole('patient')" id="tab-patient">
                <i class="fas fa-user" style="margin-right:5px"></i>Patient
            </button>
            <button class="tab <%= "medecin".equals(roleParam) ? "active" : "" %>"
                    onclick="setRole('medecin')" id="tab-medecin">
                <i class="fas fa-user-md" style="margin-right:5px"></i>Médecin
            </button>
        </div>

        <%-- Bannière succès après inscription --%>
        <% if ("1".equals(successParam)) { %>
        <div class="success-box">
            <span class="s-icon"><i class="fas fa-check-circle"></i></span>
            <div>
                <strong>Compte créé avec succès !</strong>
                Votre compte a bien été enregistré. Connectez-vous pour accéder à votre espace.
            </div>
        </div>
        <% } %>

        <%-- Message d'erreur --%>
        <% if (error != null) { %>
        <div class="error-box"><i class="fas fa-exclamation-circle"></i> <%= error %></div>
        <% } %>

        <form action="login" method="post">
            <input type="hidden" name="role" id="roleInput"
                   value="<%= "medecin".equals(roleParam) ? "medecin" : "patient" %>">

            <label class="field-label">Nom d'utilisateur</label>
            <div class="input-wrap">
                <span class="input-icon"><i class="fas fa-user"></i></span>
                <input type="text" name="username" class="field"
                       placeholder="Votre identifiant" required>
            </div>

            <label class="field-label">Mot de passe</label>
            <div class="input-wrap">
                <span class="input-icon"><i class="fas fa-lock"></i></span>
                <input type="password" name="password" id="pwdField" class="field"
                       placeholder="••••••••" required style="padding-right:38px">
                <button type="button" class="eye-btn" onclick="togglePwd()">
                    <i class="fas fa-eye" id="eyeIcon"></i>
                </button>
            </div>

            <button type="submit" class="btn">
                <i class="fas fa-sign-in-alt" style="margin-right:8px"></i>Se connecter
            </button>
        </form>

        <div class="divider">ou</div>
        <div class="signup-link">Pas encore de compte ?<a href="register.jsp">S'inscrire</a></div>
    </div>
</div>

<script>
    function setRole(r) {
        document.getElementById('roleInput').value = r;
        document.getElementById('tab-patient').classList.toggle('active', r === 'patient');
        document.getElementById('tab-medecin').classList.toggle('active', r === 'medecin');
    }
    function togglePwd() {
        const f = document.getElementById('pwdField');
        const i = document.getElementById('eyeIcon');
        f.type = f.type === 'password' ? 'text' : 'password';
        i.classList.toggle('fa-eye');
        i.classList.toggle('fa-eye-slash');
    }
</script>
</body>
</html>