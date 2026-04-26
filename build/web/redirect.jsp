<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String role = (String) session.getAttribute("role");
    String dest = null;

    if (role == null) {
        dest = request.getContextPath() + "/login.jsp";
    } else if ("ADMIN".equals(role)) {
        dest = request.getContextPath() + "/adminDashboard";   // ← corrigé
    } else if ("PATIENT".equals(role)) {
        dest = request.getContextPath() + "/patientDashboard";
    } else if ("MEDECIN".equals(role)) {
        dest = request.getContextPath() + "/medecinDashboard";
    } else {
        dest = request.getContextPath() + "/login.jsp";
    }

    String label = "ADMIN".equals(role)    ? "Espace Administrateur"
                 : "PATIENT".equals(role)  ? "Espace Patient"
                 : "MEDECIN".equals(role)  ? "Espace Médecin"
                 : "Connexion";

    String icon  = "ADMIN".equals(role)    ? "fa-user-shield"
                 : "PATIENT".equals(role)  ? "fa-user"
                 : "MEDECIN".equals(role)  ? "fa-user-md"
                 : "fa-sign-in-alt";
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DocCare — Redirection</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700;800&display=swap"
          rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Sora', sans-serif;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #0f172a;
            overflow: hidden;
        }

        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.35;
            animation: drift 8s ease-in-out infinite alternate;
            pointer-events: none;
        }
        .orb-1 { width:500px;height:500px;background:#2563eb;top:-150px;left:-150px;animation-delay:0s; }
        .orb-2 { width:400px;height:400px;background:#6366f1;bottom:-100px;right:-100px;animation-delay:-3s; }
        .orb-3 { width:300px;height:300px;background:#0ea5e9;top:40%;left:60%;animation-delay:-5s; }

        @keyframes drift {
            from { transform: translate(0,0) scale(1); }
            to   { transform: translate(30px,20px) scale(1.08); }
        }

        .card {
            position: relative;
            z-index: 10;
            background: rgba(255,255,255,0.06);
            backdrop-filter: blur(24px);
            -webkit-backdrop-filter: blur(24px);
            border: 1px solid rgba(255,255,255,0.12);
            border-radius: 28px;
            padding: 52px 56px;
            text-align: center;
            width: 100%;
            max-width: 420px;
            animation: cardIn 0.7s cubic-bezier(0.22,1,0.36,1) both;
        }

        @keyframes cardIn {
            from { opacity:0; transform:translateY(32px) scale(0.95); }
            to   { opacity:1; transform:translateY(0) scale(1); }
        }

        .logo {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 36px;
        }
        .logo-icon {
            width:42px; height:42px;
            border-radius:12px;
            background: linear-gradient(135deg,#2563eb,#6366f1);
            display:flex; align-items:center; justify-content:center;
            color:white; font-size:17px;
            box-shadow: 0 4px 18px rgba(37,99,235,0.45);
        }
        .logo-name { font-size:20px; font-weight:800; color:white; }
        .logo-name span { color:#60a5fa; }

        .role-icon-wrap {
            width:84px; height:84px;
            border-radius:50%;
            background: linear-gradient(135deg,#1d4ed8,#6366f1);
            display:flex; align-items:center; justify-content:center;
            margin: 0 auto 28px;
            font-size:32px; color:white;
            animation: pulse 2s ease-out infinite;
        }
        @keyframes pulse {
            0%   { box-shadow: 0 0 0 0 rgba(99,102,241,0.6); }
            70%  { box-shadow: 0 0 0 20px rgba(99,102,241,0); }
            100% { box-shadow: 0 0 0 0 rgba(99,102,241,0); }
        }

        .title {
            font-size:22px; font-weight:700; color:white;
            margin-bottom:8px; letter-spacing:-0.3px;
        }
        .subtitle {
            font-size:14px; color:rgba(255,255,255,0.55);
            margin-bottom:36px; line-height:1.5;
        }

        .progress-track {
            height:4px; border-radius:99px;
            background:rgba(255,255,255,0.1);
            overflow:hidden; margin-bottom:18px;
        }
        .progress-bar {
            height:100%; border-radius:99px;
            background: linear-gradient(90deg,#2563eb,#6366f1,#0ea5e9);
            background-size:200% 100%;
            animation: fillBar 1.8s cubic-bezier(0.4,0,0.2,1) forwards,
                       shimmer 1.8s linear infinite;
            width:0%;
        }
        @keyframes fillBar { to { width:100%; } }
        @keyframes shimmer {
            from { background-position:200% 0; }
            to   { background-position:-200% 0; }
        }

        .progress-label {
            font-size:12px;
            color:rgba(255,255,255,0.4);
            letter-spacing:0.04em;
        }

        .dots span { display:inline-block; animation:blink 1.2s ease-in-out infinite; }
        .dots span:nth-child(2) { animation-delay:0.2s; }
        .dots span:nth-child(3) { animation-delay:0.4s; }
        @keyframes blink {
            0%,80%,100% { opacity:0.2; }
            40%          { opacity:1; }
        }
    </style>
</head>
<body>

    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>

    <div class="card">

        <div class="logo">
            <div class="logo-icon"><i class="fas fa-heartbeat"></i></div>
            <div class="logo-name">Doc<span>Care</span></div>
        </div>

        <div class="role-icon-wrap">
            <i class="fas <%= icon %>"></i>
        </div>

        <h1 class="title">Bienvenue sur <%= label %></h1>
        <p class="subtitle">
            Chargement de votre espace en cours
            <span class="dots"><span>.</span><span>.</span><span>.</span></span>
        </p>

        <div class="progress-track">
            <div class="progress-bar"></div>
        </div>
        <p class="progress-label">Redirection automatique</p>

    </div>

    <script>
        setTimeout(function() {
            window.location.href = '<%= dest %>';
        }, 1800);
    </script>

</body>
</html>