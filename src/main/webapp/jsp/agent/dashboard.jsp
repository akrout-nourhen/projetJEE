<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.location.model.utilisateur"%>
<%
    utilisateur user = (utilisateur) session.getAttribute("utilisateur");
    if(user == null || !user.getTypeUser().equals("AGENT")){
        response.sendRedirect(request.getContextPath() + "/jsp/accesRefuse.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard Agent — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;700;800;900&display=swap" rel="stylesheet"/>
    <style>

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: #0f0f1a;
            font-family: 'Space Grotesk', sans-serif;
            color: #fff;
            min-height: 100vh;
        }

        :root {
            --dark2: #13131f;
            --border: rgba(255,255,255,0.07);
            --purple: #7C3AED;
            --purple-light: #A78BFA;
            --red: #E63946;
            --orange: #FF6B35;
            --green: #00C882;
        }

        /* ===== NAVBAR ===== */
        .navbar {
            background: rgba(15,15,26,0.97);
            border-bottom: 1px solid var(--border);
            padding: 0 40px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
            backdrop-filter: blur(12px);
        }

        .nav-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .nav-logo-box {
            width: 38px; height: 38px;
            border-radius: 10px;
            background: linear-gradient(135deg, #FF6B35, #E63946);
            display: flex; align-items: center; justify-content: center;
            font-size: 20px;
        }

        .nav-logo-name {
            font-weight: 800;
            font-size: 16px;
            color: #fff;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .nav-links a {
            padding: 7px 16px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            color: rgba(255,255,255,0.45);
            text-decoration: none;
            transition: all 0.2s;
        }

        .nav-links a:hover { color: #fff; background: rgba(255,255,255,0.05); }

        .nav-links a.active {
            background: linear-gradient(135deg, var(--purple), var(--red));
            color: #fff;
            border-radius: 20px;
        }

        .nav-links a.logout {
            border: 1.5px solid rgba(230,57,70,0.4);
            color: var(--red);
            border-radius: 20px;
        }

        .nav-links a.logout:hover {
            background: rgba(230,57,70,0.1);
            color: var(--red);
        }

        /* ===== CONTAINER ===== */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 40px 40px 60px;
        }

        /* ===== ANIMATIONS ===== */
        .anim { animation: fadeUp 0.5s ease both; }
        .d1 { animation-delay: 0.1s; }
        .d2 { animation-delay: 0.2s; }
        .d3 { animation-delay: 0.3s; }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ===== HERO ===== */
        .agent-hero {
            background: linear-gradient(135deg,
                rgba(124,58,237,0.15) 0%,
                rgba(230,57,70,0.08) 100%);
            border: 1px solid rgba(124,58,237,0.2);
            border-radius: 24px;
            padding: 36px 40px;
            margin-bottom: 36px;
            position: relative;
            overflow: hidden;
            animation: fadeUp 0.5s ease both;
        }

        .agent-hero::before {
            content: '⚡';
            position: absolute;
            right: 40px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 110px;
            opacity: 0.07;
        }

        .agent-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(230,57,70,0.12);
            border: 1px solid rgba(230,57,70,0.3);
            color: #FF8C8C;
            padding: 8px 18px;
            border-radius: 50px;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }

        .agent-hero h1 {
            font-size: 36px;
            font-weight: 900;
            letter-spacing: -1px;
            color: #fff;
            margin-bottom: 8px;
        }

        .agent-hero h1 span {
            background: linear-gradient(135deg, var(--orange), var(--red));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .agent-hero p {
            color: rgba(255,255,255,0.4);
            font-size: 14px;
        }

        /* ===== STATS GRID ===== */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 36px;
        }

        .stat-card {
            background: var(--dark2);
            border: 1px solid var(--border);
            border-radius: 22px;
            padding: 32px 28px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .stat-card:hover {
            transform: translateY(-6px);
            border-color: rgba(124,58,237,0.3);
            box-shadow: 0 24px 48px rgba(0,0,0,0.4);
        }

        /* colored bottom bar */
        .stat-card::after {
            content: '';
            position: absolute;
            bottom: 0; left: 0; right: 0;
            height: 3px;
        }

        .stat-card.c-purple::after { background: linear-gradient(90deg, #7C3AED, #A78BFA); }
        .stat-card.c-red::after    { background: linear-gradient(90deg, #E63946, #FF6B35); }
        .stat-card.c-green::after  { background: linear-gradient(90deg, #00C882, #00E5A0); }

        /* glow accent top-right */
        .stat-card::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 120px; height: 120px;
            border-radius: 50%;
            opacity: 0.08;
        }

        .stat-card.c-purple::before { background: #7C3AED; }
        .stat-card.c-red::before    { background: #E63946; }
        .stat-card.c-green::before  { background: #00C882; }

        .stat-ic {
            font-size: 32px;
            margin-bottom: 4px;
        }

        .stat-n2 {
            font-size: 48px;
            font-weight: 900;
            line-height: 1;
        }

        .stat-card.c-purple .stat-n2 { background: linear-gradient(135deg, #A78BFA, #7C3AED); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .stat-card.c-red    .stat-n2 { background: linear-gradient(135deg, #E63946, #FF6B35); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .stat-card.c-green  .stat-n2 { background: linear-gradient(135deg, #00C882, #00E5A0); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }

        .stat-lb {
            font-size: 14px;
            font-weight: 600;
            color: rgba(255,255,255,0.4);
            margin-bottom: 8px;
            flex: 1;
        }

        /* ===== BUTTONS ===== */
        .btn-manage {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 11px 20px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 800;
            text-decoration: none;
            font-family: 'Space Grotesk', sans-serif;
            transition: all 0.25s;
            width: fit-content;
        }

        .stat-card.c-purple .btn-manage {
            background: rgba(124,58,237,0.15);
            border: 1px solid rgba(124,58,237,0.3);
            color: var(--purple-light);
        }

        .stat-card.c-purple .btn-manage:hover {
            background: rgba(124,58,237,0.28);
            transform: translateX(3px);
        }

        .stat-card.c-red .btn-manage {
            background: rgba(230,57,70,0.12);
            border: 1px solid rgba(230,57,70,0.28);
            color: #FF8C8C;
        }

        .stat-card.c-red .btn-manage:hover {
            background: rgba(230,57,70,0.22);
            transform: translateX(3px);
        }

        .stat-card.c-green .btn-manage {
            background: rgba(0,200,130,0.1);
            border: 1px solid rgba(0,200,130,0.25);
            color: var(--green);
        }

        .stat-card.c-green .btn-manage:hover {
            background: rgba(0,200,130,0.2);
            transform: translateX(3px);
        }

        /* ===== QUICK ACTIONS ===== */
        .section-title {
            font-size: 18px;
            font-weight: 800;
            color: #fff;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quick-actions {
            background: var(--dark2);
            border: 1px solid var(--border);
            border-radius: 22px;
            padding: 28px;
            position: relative;
            overflow: hidden;
            animation: fadeUp 0.5s 0.35s ease both;
        }

        .quick-actions::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 3px;
            background: linear-gradient(90deg, #7C3AED, #E63946, #FF6B35);
        }

        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
        }

        .action-btn {
            display: flex;
            align-items: center;
            gap: 12px;
            background: rgba(255,255,255,0.03);
            border: 1px solid rgba(255,255,255,0.07);
            border-radius: 14px;
            padding: 16px 18px;
            text-decoration: none;
            color: rgba(255,255,255,0.7);
            font-size: 14px;
            font-weight: 700;
            transition: all 0.25s;
        }

        .action-btn:hover {
            background: rgba(124,58,237,0.08);
            border-color: rgba(124,58,237,0.25);
            color: #fff;
            transform: translateY(-2px);
        }

        .action-btn .aico {
            width: 38px; height: 38px;
            border-radius: 10px;
            display: flex; align-items: center; justify-content: center;
            font-size: 18px;
            flex-shrink: 0;
        }

        .action-btn .aico.purple { background: rgba(124,58,237,0.15); }
        .action-btn .aico.red    { background: rgba(230,57,70,0.15); }
        .action-btn .aico.green  { background: rgba(0,200,130,0.15); }
        .action-btn .aico.blue   { background: rgba(59,130,246,0.15); }
        .action-btn .aico.orange { background: rgba(255,107,53,0.15); }

        /* ===== FOOTER ===== */
        footer {
            text-align: center;
            padding: 28px;
            font-size: 13px;
            color: rgba(255,255,255,0.2);
            border-top: 1px solid var(--border);
        }

        footer strong { color: rgba(255,255,255,0.4); }

    </style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar">
    <a class="nav-logo" href="#">
        <div class="nav-logo-box">🚗</div>
        <span class="nav-logo-name">LocationAuto</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/voiture?action=list" class="active">Voitures</a>
        <a href="${pageContext.request.contextPath}/categorie?action=list">Catégories</a>
        <a href="${pageContext.request.contextPath}/reservation?action=list">Réservations</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">🚪 Déconnexion</a>
    </div>
</nav>

<div class="container">

    <!-- HERO -->
    <div class="agent-hero">
        <div class="agent-badge">⚡ AGENT PANEL</div>
        <h1>Bonjour, <span><%= user.getNom() %> 👋</span></h1>
        <p>Tableau de bord Agent — Gérez voitures, catégories et réservations</p>
    </div>

    <!-- STATS -->
    <div class="stats-row">
        <div class="stat-card c-purple anim d1">
            <div class="stat-ic">🚗</div>
            <div class="stat-n2">—</div>
            <div class="stat-lb">Voitures enregistrées</div>
            <a href="${pageContext.request.contextPath}/voiture?action=list" class="btn-manage">
                Gérer →
            </a>
        </div>
        <div class="stat-card c-red anim d2">
            <div class="stat-ic">📂</div>
            <div class="stat-n2">—</div>
            <div class="stat-lb">Catégories actives</div>
            <a href="${pageContext.request.contextPath}/categorie?action=list" class="btn-manage">
                Gérer →
            </a>
        </div>
        <div class="stat-card c-green anim d3">
            <div class="stat-ic">📋</div>
            <div class="stat-n2">—</div>
            <div class="stat-lb">Réservations totales</div>
            <a href="${pageContext.request.contextPath}/reservation?action=list" class="btn-manage">
                Voir →
            </a>
        </div>
    </div>

    <!-- QUICK ACTIONS -->
    <div class="quick-actions">
        <div class="section-title">🔧 Actions rapides</div>
        <div class="actions-grid">
            <a href="${pageContext.request.contextPath}/voiture?action=add" class="action-btn">
                <div class="aico purple">➕</div>
                Ajouter une voiture
            </a>
            <a href="${pageContext.request.contextPath}/categorie?action=add" class="action-btn">
                <div class="aico red">🗂️</div>
                Nouvelle catégorie
            </a>
            <a href="${pageContext.request.contextPath}/reservation?action=list" class="action-btn">
                <div class="aico green">📋</div>
                Voir réservations
            </a>
            <a href="${pageContext.request.contextPath}/voiture?action=list" class="action-btn">
                <div class="aico orange">🔍</div>
                Parcourir le parc
            </a>
            <a href="${pageContext.request.contextPath}/categorie?action=list" class="action-btn">
                <div class="aico blue">📂</div>
                Gérer catégories
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="action-btn">
                <div class="aico red">🚪</div>
                Déconnexion
            </a>
        </div>
    </div>

</div>

<footer>© 2026 <strong>LocationAuto</strong> — Tous droits réservés</footer>

</body>
</html>
