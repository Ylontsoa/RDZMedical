<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String sessionUser = (String) session.getAttribute("user");
    String sessionRole = (String) session.getAttribute("role");
    if (sessionUser != null) {
        if ("ADMIN".equalsIgnoreCase(sessionRole)) {
            response.sendRedirect(request.getContextPath() + "/adminDashboard");
        } else if ("MEDECIN".equalsIgnoreCase(sessionRole)) {
            response.sendRedirect(request.getContextPath() + "/medecinDashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/patientDashboard");
        }
        return;
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DocCare – Plateforme Médicale</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap" rel="stylesheet">
    <style>
        * { font-family: 'Inter', sans-serif; }
        .hero-gradient { background: linear-gradient(135deg, #0f172a 0%, #1e3a5f 50%, #1d4ed8 100%); }
        .card-hover { transition: all 0.25s ease; }
        .card-hover:hover { transform: translateY(-5px); box-shadow: 0 20px 40px rgba(0,0,0,0.12); }
        .float-anim { animation: float 6s ease-in-out infinite; }
        @keyframes float { 0%,100%{transform:translateY(0)} 50%{transform:translateY(-12px)} }
        .blob { position:absolute; border-radius:50%; filter:blur(80px); opacity:0.15; }
        .gradient-text { background:linear-gradient(135deg,#60a5fa,#a78bfa); -webkit-background-clip:text; -webkit-text-fill-color:transparent; background-clip:text; }
        .btn-primary { background:linear-gradient(135deg,#2563eb,#6366f1); transition:all 0.2s; }
        .btn-primary:hover { opacity:0.9; transform:translateY(-2px); box-shadow:0 8px 25px rgba(37,99,235,0.4); }
        .nav-blur { background:rgba(255,255,255,0.95); backdrop-filter:blur(20px); }
        .specialty-card { transition:all 0.2s; }
        .specialty-card:hover { transform:translateY(-3px); }
        .feature-icon { background:linear-gradient(135deg,#dbeafe,#ede9fe); }
    </style>
</head>
<body class="bg-white overflow-x-hidden">

<!-- ======== NAVBAR ======== -->
<nav class="nav-blur fixed top-0 left-0 right-0 z-50 border-b border-slate-100 shadow-sm">
    <div class="max-w-7xl mx-auto px-6 py-3.5 flex items-center justify-between">

        <!-- Logo -->
        <div class="flex items-center gap-3">
            <div class="w-10 h-10 rounded-xl btn-primary flex items-center justify-center shadow-lg">
                <i class="fas fa-stethoscope text-white text-sm"></i>
            </div>
            <div>
                <div class="flex items-center">
                    <span class="text-xl font-black text-slate-900">Doc</span>
                    <span class="text-xl font-black text-blue-600">Care</span>
                </div>
                <div class="text-[10px] font-semibold text-slate-400 -mt-0.5 tracking-wider">PLATEFORME MÉDICALE</div>
            </div>
        </div>

        <!-- Liens nav -->
        <div class="hidden md:flex items-center gap-8">
            <a href="#services"        class="text-sm font-medium text-slate-600 hover:text-blue-600 transition-colors">Services</a>
            <a href="#specialites"     class="text-sm font-medium text-slate-600 hover:text-blue-600 transition-colors">Spécialités</a>
            <a href="#fonctionnalites" class="text-sm font-medium text-slate-600 hover:text-blue-600 transition-colors">Fonctionnalités</a>
            <a href="#contact"         class="text-sm font-medium text-slate-600 hover:text-blue-600 transition-colors">Contact</a>
        </div>

        <!-- CTA -->
        <div class="flex items-center gap-3">
            <a href="<%= request.getContextPath() %>/login.jsp"
               class="text-sm font-semibold text-blue-600 hover:text-blue-700 transition-colors px-4 py-2 rounded-xl hover:bg-blue-50">
                Se connecter
            </a>
            <a href="<%= request.getContextPath() %>/register.jsp"
               class="btn-primary text-white text-sm font-semibold px-5 py-2.5 rounded-xl flex items-center gap-2 no-underline">
                <i class="fas fa-user-plus text-xs"></i> S'inscrire
            </a>
        </div>
    </div>
</nav>

<!-- ======== HERO ======== -->
<section class="hero-gradient min-h-screen flex items-center relative overflow-hidden pt-16">

    <div class="blob w-96 h-96 bg-blue-500 top-10 -left-20"></div>
    <div class="blob w-80 h-80 bg-indigo-500 bottom-20 right-10"></div>
    <div class="blob w-64 h-64 bg-purple-500 top-1/2 left-1/2"></div>
    <div class="absolute top-20 right-20 w-64 h-64 rounded-full border border-white/10"></div>
    <div class="absolute top-32 right-32 w-40 h-40 rounded-full border border-white/10"></div>
    <div class="absolute bottom-20 left-10 w-48 h-48 rounded-full border border-white/10"></div>

    <div class="max-w-7xl mx-auto px-6 py-20 relative z-10">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-16 items-center">

            <!-- Texte gauche -->
            <div>
                <div class="inline-flex items-center gap-2 bg-white/10 backdrop-blur border border-white/20 text-white text-xs font-bold px-4 py-2 rounded-full mb-6 uppercase tracking-wider">
                    <i class="fas fa-shield-alt text-blue-300"></i>
                    Plateforme médicale certifiée
                </div>

                <h1 class="text-5xl lg:text-6xl font-black text-white leading-tight mb-6">
                    Votre santé,<br>
                    <span class="gradient-text">notre priorité</span>
                </h1>

                <p class="text-white/70 text-lg leading-relaxed mb-8 max-w-lg">
                    Prenez rendez-vous avec des médecins qualifiés, gérez vos consultations et suivez votre parcours de soin en toute simplicité.
                </p>

                <div class="flex flex-wrap gap-4 mb-10">
                    <a href="<%= request.getContextPath() %>/login.jsp?role=patient"
                       class="btn-primary text-white font-bold px-8 py-4 rounded-2xl flex items-center gap-3 text-sm no-underline shadow-xl">
                        <i class="fas fa-user-injured"></i> Je suis Patient
                    </a>
                    <a href="<%= request.getContextPath() %>/login.jsp?role=medecin"
                       class="bg-white/10 backdrop-blur border border-white/25 text-white font-bold px-8 py-4 rounded-2xl flex items-center gap-3 text-sm hover:bg-white/20 transition-all no-underline">
                        <i class="fas fa-user-doctor"></i> Je suis Médecin
                    </a>
                </div>

                <div class="flex flex-wrap gap-6">
                    <div class="flex items-center gap-2 text-white/60 text-xs font-medium">
                        <i class="fas fa-lock text-emerald-400"></i> Données sécurisées
                    </div>
                    <div class="flex items-center gap-2 text-white/60 text-xs font-medium">
                        <i class="fas fa-clock text-blue-400"></i> Disponible 24h/24
                    </div>
                    <div class="flex items-center gap-2 text-white/60 text-xs font-medium">
                        <i class="fas fa-star text-amber-400"></i> Service certifié
                    </div>
                </div>
            </div>

            <!-- Illustration droite -->
            <div class="hidden lg:flex justify-center">
                <div class="relative">
                    <div class="float-anim bg-white/10 backdrop-blur-xl border border-white/20 rounded-3xl p-8 w-80 shadow-2xl">
                        <div class="flex items-center gap-4 mb-6">
                            <div class="w-16 h-16 rounded-2xl bg-gradient-to-br from-blue-400 to-indigo-600 flex items-center justify-center shadow-lg">
                                <i class="fas fa-user-doctor text-white text-2xl"></i>
                            </div>
                            <div>
                                <div class="text-white font-bold text-base">Dr. Martin</div>
                                <div class="text-white/60 text-sm">Cardiologie</div>
                                <div class="flex gap-0.5 mt-1">
                                    <i class="fas fa-star text-amber-400 text-xs"></i>
                                    <i class="fas fa-star text-amber-400 text-xs"></i>
                                    <i class="fas fa-star text-amber-400 text-xs"></i>
                                    <i class="fas fa-star text-amber-400 text-xs"></i>
                                    <i class="fas fa-star text-amber-400 text-xs"></i>
                                </div>
                            </div>
                        </div>
                        <div class="space-y-3">
                            <div class="bg-white/10 rounded-xl p-3 flex items-center gap-3">
                                <i class="fas fa-calendar-check text-emerald-400"></i>
                                <div>
                                    <div class="text-white text-xs font-semibold">Prochain RDV</div>
                                    <div class="text-white/60 text-xs">Demain à 10h30</div>
                                </div>
                                <span class="ml-auto text-xs bg-emerald-500/20 text-emerald-400 px-2 py-1 rounded-full font-bold">Confirmé</span>
                            </div>
                            <div class="bg-white/10 rounded-xl p-3 flex items-center gap-3">
                                <i class="fas fa-clock text-blue-400"></i>
                                <div>
                                    <div class="text-white text-xs font-semibold">Consultation</div>
                                    <div class="text-white/60 text-xs">Mercredi 14h00</div>
                                </div>
                                <span class="ml-auto text-xs bg-amber-500/20 text-amber-400 px-2 py-1 rounded-full font-bold">En attente</span>
                            </div>
                        </div>
                    </div>
                    <div class="absolute -top-4 -right-4 bg-emerald-500 text-white text-xs font-bold px-3 py-2 rounded-xl shadow-lg flex items-center gap-1.5">
                        <i class="fas fa-circle text-[6px] animate-pulse"></i> En ligne
                    </div>
                    <div class="absolute -bottom-4 -left-4 bg-white text-slate-800 text-xs font-bold px-4 py-2.5 rounded-xl shadow-xl flex items-center gap-2">
                        <i class="fas fa-shield-alt text-blue-600"></i> Données protégées
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Vague -->
    <div class="absolute bottom-0 left-0 right-0">
        <svg viewBox="0 0 1440 80" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M0 80L1440 80L1440 40C1200 0 960 80 720 60C480 40 240 0 0 40L0 80Z" fill="white"/>
        </svg>
    </div>
</section>

<!-- ======== SERVICES ======== -->
<section id="services" class="py-20 bg-white">
    <div class="max-w-7xl mx-auto px-6">
        <div class="text-center mb-14">
            <div class="inline-flex items-center gap-2 bg-blue-50 text-blue-600 text-xs font-bold px-4 py-2 rounded-full mb-4 uppercase tracking-wider">
                <i class="fas fa-briefcase-medical"></i> Nos services
            </div>
            <h2 class="text-4xl font-black text-slate-900 mb-4">Tout ce dont vous avez besoin</h2>
            <p class="text-slate-500 max-w-xl mx-auto text-base">
                Une plateforme complète pour patients et médecins, conçue pour simplifier la gestion médicale.
            </p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div class="card-hover bg-white rounded-3xl p-8 border border-slate-100 shadow-sm">
                <div class="w-14 h-14 feature-icon rounded-2xl flex items-center justify-center mb-6">
                    <i class="fas fa-calendar-plus text-blue-600 text-xl"></i>
                </div>
                <h3 class="text-xl font-bold text-slate-900 mb-3">Prise de RDV en ligne</h3>
                <p class="text-slate-500 text-sm leading-relaxed">
                    Réservez une consultation avec votre médecin en quelques clics, 24h/24 et 7j/7, sans attente téléphonique.
                </p>
                <div class="mt-6 flex items-center gap-2 text-blue-600 font-semibold text-sm">
                    <span>En savoir plus</span> <i class="fas fa-arrow-right text-xs"></i>
                </div>
            </div>

            <div class="card-hover bg-white rounded-3xl p-8 border border-slate-100 shadow-sm">
                <div class="w-14 h-14 feature-icon rounded-2xl flex items-center justify-center mb-6">
                    <i class="fas fa-user-doctor text-indigo-600 text-xl"></i>
                </div>
                <h3 class="text-xl font-bold text-slate-900 mb-3">Médecins qualifiés</h3>
                <p class="text-slate-500 text-sm leading-relaxed">
                    Accédez à un réseau de médecins certifiés dans toutes les spécialités médicales, proches de chez vous.
                </p>
                <div class="mt-6 flex items-center gap-2 text-indigo-600 font-semibold text-sm">
                    <span>Voir les médecins</span> <i class="fas fa-arrow-right text-xs"></i>
                </div>
            </div>

            <div class="card-hover bg-white rounded-3xl p-8 border border-slate-100 shadow-sm">
                <div class="w-14 h-14 feature-icon rounded-2xl flex items-center justify-center mb-6">
                    <i class="fas fa-file-medical text-emerald-600 text-xl"></i>
                </div>
                <h3 class="text-xl font-bold text-slate-900 mb-3">Dossier médical</h3>
                <p class="text-slate-500 text-sm leading-relaxed">
                    Consultez votre historique de consultations, ordonnances et résultats d'analyses à tout moment.
                </p>
                <div class="mt-6 flex items-center gap-2 text-emerald-600 font-semibold text-sm">
                    <span>Accéder</span> <i class="fas fa-arrow-right text-xs"></i>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ======== SPÉCIALITÉS ======== -->
<section id="specialites" class="py-20 bg-slate-50">
    <div class="max-w-7xl mx-auto px-6">
        <div class="text-center mb-14">
            <div class="inline-flex items-center gap-2 bg-indigo-50 text-indigo-600 text-xs font-bold px-4 py-2 rounded-full mb-4 uppercase tracking-wider">
                <i class="fas fa-stethoscope"></i> Spécialités
            </div>
            <h2 class="text-4xl font-black text-slate-900 mb-4">Nos domaines médicaux</h2>
            <p class="text-slate-500 max-w-xl mx-auto">Des experts dans chaque spécialité pour prendre soin de vous.</p>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 lg:grid-cols-6 gap-4">
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-red-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-heart text-red-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Cardiologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-purple-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-brain text-purple-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Neurologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-amber-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-bone text-amber-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Orthopédie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-blue-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-eye text-blue-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Ophtalmologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-teal-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-tooth text-teal-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Dentisterie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-pink-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-baby text-pink-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Pédiatrie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-cyan-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-lungs text-cyan-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Pneumologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-green-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-flask text-green-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Biologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-indigo-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-shield-virus text-indigo-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Immunologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-rose-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-venus-mars text-rose-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Gynécologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-orange-50 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-microscope text-orange-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Dermatologie</div>
            </div>
            <div class="specialty-card bg-white rounded-2xl p-4 text-center border border-slate-100 shadow-sm">
                <div class="w-12 h-12 bg-slate-100 rounded-xl flex items-center justify-center mx-auto mb-3">
                    <i class="fas fa-dumbbell text-slate-500"></i>
                </div>
                <div class="text-xs font-bold text-slate-700">Rhumatologie</div>
            </div>
        </div>
    </div>
</section>

<!-- ======== FONCTIONNALITÉS ======== -->
<section id="fonctionnalites" class="py-20 bg-white">
    <div class="max-w-7xl mx-auto px-6">
        <div class="grid grid-cols-1 lg:grid-cols-2 gap-16 items-center">

            <div>
                <div class="inline-flex items-center gap-2 bg-emerald-50 text-emerald-600 text-xs font-bold px-4 py-2 rounded-full mb-6 uppercase tracking-wider">
                    <i class="fas fa-rocket"></i> Fonctionnalités
                </div>
                <h2 class="text-4xl font-black text-slate-900 mb-6 leading-tight">
                    Simplifions votre<br>parcours de soin
                </h2>
                <p class="text-slate-500 mb-8 leading-relaxed">
                    DocCare réunit patients et médecins sur une interface intuitive et sécurisée, pour une expérience médicale fluide de bout en bout.
                </p>
                <div class="space-y-5">
                    <div class="flex items-start gap-4">
                        <div class="w-11 h-11 bg-blue-50 rounded-xl flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-calendar-check text-blue-600"></i>
                        </div>
                        <div>
                            <h4 class="font-bold text-slate-900 mb-1">Prise de RDV instantanée</h4>
                            <p class="text-slate-500 text-sm">Réservez en 2 clics, disponible à toute heure.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-4">
                        <div class="w-11 h-11 bg-violet-50 rounded-xl flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-bell text-violet-600"></i>
                        </div>
                        <div>
                            <h4 class="font-bold text-slate-900 mb-1">Rappels automatiques</h4>
                            <p class="text-slate-500 text-sm">Notifications avant chaque consultation, aucun oubli.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-4">
                        <div class="w-11 h-11 bg-emerald-50 rounded-xl flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-lock text-emerald-600"></i>
                        </div>
                        <div>
                            <h4 class="font-bold text-slate-900 mb-1">Données sécurisées</h4>
                            <p class="text-slate-500 text-sm">Vos informations médicales protégées et chiffrées.</p>
                        </div>
                    </div>
                    <div class="flex items-start gap-4">
                        <div class="w-11 h-11 bg-amber-50 rounded-xl flex items-center justify-center flex-shrink-0">
                            <i class="fas fa-chart-line text-amber-600"></i>
                        </div>
                        <div>
                            <h4 class="font-bold text-slate-900 mb-1">Suivi médical complet</h4>
                            <p class="text-slate-500 text-sm">Historique complet de toutes vos consultations.</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="grid grid-cols-2 gap-4">
                <div class="card-hover bg-white rounded-2xl p-6 border border-slate-100 shadow-sm text-center">
                    <div class="w-12 h-12 bg-blue-50 rounded-xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-calendar-check text-blue-600 text-lg"></i>
                    </div>
                    <div class="font-bold text-slate-800 text-sm mb-1">RDV en ligne</div>
                    <div class="text-slate-400 text-xs">Simple & rapide</div>
                </div>
                <div class="card-hover bg-white rounded-2xl p-6 border border-slate-100 shadow-sm text-center">
                    <div class="w-12 h-12 bg-indigo-50 rounded-xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-user-doctor text-indigo-600 text-lg"></i>
                    </div>
                    <div class="font-bold text-slate-800 text-sm mb-1">Médecins experts</div>
                    <div class="text-slate-400 text-xs">Certifiés & disponibles</div>
                </div>
                <div class="card-hover bg-white rounded-2xl p-6 border border-slate-100 shadow-sm text-center">
                    <div class="w-12 h-12 bg-emerald-50 rounded-xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-shield-alt text-emerald-600 text-lg"></i>
                    </div>
                    <div class="font-bold text-slate-800 text-sm mb-1">100% sécurisé</div>
                    <div class="text-slate-400 text-xs">RGPD conforme</div>
                </div>
                <div class="card-hover bg-white rounded-2xl p-6 border border-slate-100 shadow-sm text-center">
                    <div class="w-12 h-12 bg-violet-50 rounded-xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-mobile-alt text-violet-600 text-lg"></i>
                    </div>
                    <div class="font-bold text-slate-800 text-sm mb-1">Multi-appareils</div>
                    <div class="text-slate-400 text-xs">PC, tablette, mobile</div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ======== CTA ======== -->
<section class="py-20 bg-gradient-to-br from-blue-600 to-indigo-700 relative overflow-hidden">
    <div class="blob w-96 h-96 bg-white top-0 -right-20"></div>
    <div class="blob w-64 h-64 bg-indigo-300 bottom-0 left-10"></div>
    <div class="max-w-4xl mx-auto px-6 text-center relative z-10">
        <div class="inline-flex items-center gap-2 bg-white/15 border border-white/25 text-white text-xs font-bold px-4 py-2 rounded-full mb-6 uppercase tracking-wider">
            <i class="fas fa-door-open"></i> Rejoignez-nous
        </div>
        <h2 class="text-4xl font-black text-white mb-4">Prêt à prendre soin de votre santé ?</h2>
        <p class="text-white/70 mb-10 text-lg max-w-xl mx-auto">
            Créez votre compte gratuitement et accédez à tous nos services médicaux en quelques minutes.
        </p>
        <div class="flex flex-wrap justify-center gap-4">
            <a href="<%= request.getContextPath() %>/register.jsp"
               class="bg-white text-blue-700 font-bold px-8 py-4 rounded-2xl flex items-center gap-3 text-sm hover:bg-blue-50 transition-all shadow-xl no-underline">
                <i class="fas fa-user-plus"></i> Créer un compte Patient
            </a>
            <a href="<%= request.getContextPath() %>/login.jsp"
               class="bg-white/15 backdrop-blur border border-white/30 text-white font-bold px-8 py-4 rounded-2xl flex items-center gap-3 text-sm hover:bg-white/25 transition-all no-underline">
                <i class="fas fa-sign-in-alt"></i> Se connecter
            </a>
        </div>
    </div>
</section>

<!-- ======== CONTACT ======== -->
<section id="contact" class="py-20 bg-white">
    <div class="max-w-4xl mx-auto px-6">
        <div class="text-center mb-12">
            <div class="inline-flex items-center gap-2 bg-slate-100 text-slate-600 text-xs font-bold px-4 py-2 rounded-full mb-4 uppercase tracking-wider">
                <i class="fas fa-envelope"></i> Contact
            </div>
            <h2 class="text-3xl font-black text-slate-900 mb-3">Une question ?</h2>
            <p class="text-slate-500">Notre équipe est disponible pour vous accompagner.</p>
        </div>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
            <div class="text-center bg-slate-50 rounded-2xl p-8 border border-slate-100">
                <div class="w-14 h-14 bg-blue-50 rounded-2xl flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-envelope text-blue-600 text-xl"></i>
                </div>
                <h4 class="font-bold text-slate-800 mb-2">Email</h4>
                <p class="text-slate-500 text-sm">contact@doccare.fr</p>
            </div>
            <div class="text-center bg-slate-50 rounded-2xl p-8 border border-slate-100">
                <div class="w-14 h-14 bg-emerald-50 rounded-2xl flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-phone text-emerald-600 text-xl"></i>
                </div>
                <h4 class="font-bold text-slate-800 mb-2">Téléphone</h4>
                <p class="text-slate-500 text-sm">+33 1 23 45 67 89</p>
            </div>
            <div class="text-center bg-slate-50 rounded-2xl p-8 border border-slate-100">
                <div class="w-14 h-14 bg-violet-50 rounded-2xl flex items-center justify-center mx-auto mb-4">
                    <i class="fas fa-clock text-violet-600 text-xl"></i>
                </div>
                <h4 class="font-bold text-slate-800 mb-2">Horaires</h4>
                <p class="text-slate-500 text-sm">Lun–Ven : 8h – 18h</p>
            </div>
        </div>
    </div>
</section>

<!-- ======== FOOTER ======== -->
<footer class="bg-slate-900 text-white py-14">
    <div class="max-w-7xl mx-auto px-6">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-10 mb-10">

            <div class="md:col-span-2">
                <div class="flex items-center gap-3 mb-4">
                    <div class="w-10 h-10 rounded-xl btn-primary flex items-center justify-center">
                        <i class="fas fa-stethoscope text-white text-sm"></i>
                    </div>
                    <div>
                        <span class="text-lg font-black">Doc</span>
                        <span class="text-lg font-black text-blue-400">Care</span>
                    </div>
                </div>
                <p class="text-slate-400 text-sm leading-relaxed max-w-xs">
                    Plateforme moderne de gestion de rendez-vous médicaux, connectant patients et médecins.
                </p>
                <div class="flex gap-3 mt-5">
                    <div class="w-9 h-9 bg-slate-800 rounded-xl flex items-center justify-center cursor-pointer hover:bg-blue-600 transition-colors">
                        <i class="fab fa-facebook-f text-slate-400 text-sm"></i>
                    </div>
                    <div class="w-9 h-9 bg-slate-800 rounded-xl flex items-center justify-center cursor-pointer hover:bg-blue-400 transition-colors">
                        <i class="fab fa-twitter text-slate-400 text-sm"></i>
                    </div>
                    <div class="w-9 h-9 bg-slate-800 rounded-xl flex items-center justify-center cursor-pointer hover:bg-blue-700 transition-colors">
                        <i class="fab fa-linkedin-in text-slate-400 text-sm"></i>
                    </div>
                    <div class="w-9 h-9 bg-slate-800 rounded-xl flex items-center justify-center cursor-pointer hover:bg-pink-600 transition-colors">
                        <i class="fab fa-instagram text-slate-400 text-sm"></i>
                    </div>
                </div>
            </div>

            <div>
                <h4 class="font-bold text-sm mb-4 uppercase tracking-wider text-slate-300">Plateforme</h4>
                <ul class="space-y-2.5">
                    <li><a href="#services"        class="text-slate-500 hover:text-white text-sm transition-colors">Services</a></li>
                    <li><a href="#specialites"     class="text-slate-500 hover:text-white text-sm transition-colors">Spécialités</a></li>
                    <li><a href="#fonctionnalites" class="text-slate-500 hover:text-white text-sm transition-colors">Fonctionnalités</a></li>
                    <li><a href="#contact"         class="text-slate-500 hover:text-white text-sm transition-colors">Contact</a></li>
                </ul>
            </div>

            <div>
                <h4 class="font-bold text-sm mb-4 uppercase tracking-wider text-slate-300">Légal</h4>
                <ul class="space-y-2.5">
                    <li><a href="#" class="text-slate-500 hover:text-white text-sm transition-colors">Confidentialité</a></li>
                    <li><a href="#" class="text-slate-500 hover:text-white text-sm transition-colors">CGU</a></li>
                    <li><a href="#" class="text-slate-500 hover:text-white text-sm transition-colors">Mentions légales</a></li>
                    <li><a href="#" class="text-slate-500 hover:text-white text-sm transition-colors">RGPD</a></li>
                </ul>
            </div>
        </div>

        <div class="border-t border-slate-800 pt-8 flex flex-col md:flex-row items-center justify-between gap-4">
            <p class="text-slate-500 text-sm">&copy; 2026 DocCare — Tous droits réservés</p>
            <div class="flex items-center gap-2 text-slate-500 text-xs">
                <i class="fas fa-shield-alt text-emerald-500"></i>
                <span>Données sécurisées & RGPD conforme</span>
            </div>
        </div>
    </div>
</footer>

<!-- Smooth scroll -->
<script>
    document.querySelectorAll('a[href^="#"]').forEach(a => {
        a.addEventListener('click', e => {
            e.preventDefault();
            const t = document.querySelector(a.getAttribute('href'));
            if (t) t.scrollIntoView({ behavior:'smooth', block:'start' });
        });
    });
</script>

</body>
</html>