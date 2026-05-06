<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.location.model.utilisateur"%>
<%@ page import="com.location.dao.utilisateurDAO"%>
<%@ page import="java.util.List"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%
    utilisateur user = (utilisateur) session.getAttribute("utilisateur");
    if(user == null || !user.getTypeUser().equals("ADMIN")){
        response.sendRedirect(request.getContextPath() + "/jsp/accesRefuse.jsp");
        return;
    }
    List<utilisateur> listeAgents = new utilisateurDAO().getAllUtilisateurs();
    request.setAttribute("listeAgents", listeAgents);
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Space+Grotesk:wght@400;500;700;800;900&display=swap" rel="stylesheet"/>
    <style>

        /* ===== RESET & BASE ===== */
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            background: #0f0f1a;
            font-family: 'Space Grotesk', sans-serif;
            color: #fff;
            min-height: 100vh;
        }

        /* ===== VARIABLES ===== */
        :root {
            --dark1: #0f0f1a;
            --dark2: #13131f;
            --dark3: #1a1a2e;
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
            gap: 8px;
        }

        .nav-links a {
            padding: 7px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            color: rgba(255,255,255,0.45);
            cursor: pointer;
            text-decoration: none;
            transition: color 0.2s;
        }

        .nav-links a:hover { color: #fff; }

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
        .anim-d1 { animation-delay: 0.1s; }
        .anim-d2 { animation-delay: 0.2s; }
        .anim-d3 { animation-delay: 0.3s; }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(20px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        /* ===== ADMIN HERO ===== */
        .admin-hero {
            background: linear-gradient(135deg,
                rgba(124,58,237,0.15) 0%,
                rgba(230,57,70,0.08) 100%);
            border: 1px solid rgba(124,58,237,0.2);
            border-radius: 24px;
            padding: 36px 40px;
            margin-bottom: 36px;
            position: relative;
            overflow: hidden;
        }

        .admin-hero::before {
            content: '👑';
            position: absolute;
            right: 40px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 100px;
            opacity: 0.08;
        }

        .admin-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(124,58,237,0.15);
            border: 1px solid rgba(124,58,237,0.35);
            color: var(--purple-light);
            padding: 8px 18px;
            border-radius: 50px;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 16px;
        }

        .admin-hero h1 {
            font-size: 36px;
            font-weight: 900;
            letter-spacing: -1px;
            color: #fff;
            margin-bottom: 8px;
        }

        .admin-hero h1 span {
            background: linear-gradient(135deg, var(--purple-light), var(--red));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .admin-hero p {
            color: rgba(255,255,255,0.4);
            font-size: 14px;
        }

        /* ===== STATS ===== */
        .stats-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
            margin-bottom: 36px;
        }

        .stat-box {
            background: var(--dark2);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 28px;
            position: relative;
            overflow: hidden;
            transition: all 0.3s;
            cursor: default;
        }

        .stat-box:hover {
            transform: translateY(-5px);
            border-color: rgba(124,58,237,0.3);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        .stat-box::after {
            content: '';
            position: absolute;
            bottom: 0; left: 0; right: 0;
            height: 3px;
        }

        .stat-box.purple::after { background: linear-gradient(90deg, #7C3AED, #A78BFA); }
        .stat-box.red::after    { background: linear-gradient(90deg, #E63946, #FF6B35); }
        .stat-box.green::after  { background: linear-gradient(90deg, #00C882, #00E5A0); }

        .stat-top {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .stat-icon {
            width: 48px; height: 48px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px;
        }

        .stat-icon.purple { background: rgba(124,58,237,0.15); }
        .stat-icon.red    { background: rgba(230,57,70,0.15); }
        .stat-icon.green  { background: rgba(0,200,130,0.15); }

        .stat-trend {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 20px;
        }

        .stat-trend.up   { background: rgba(0,200,130,0.1); color: #00C882; }
        .stat-trend.down { background: rgba(230,57,70,0.1); color: #FF8C8C; }

        .stat-num {
            font-size: 42px;
            font-weight: 900;
            line-height: 1;
            margin-bottom: 6px;
        }

        .stat-box.purple .stat-num { background: linear-gradient(135deg, #A78BFA, #7C3AED); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .stat-box.red    .stat-num { background: linear-gradient(135deg, #E63946, #FF6B35); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .stat-box.green  .stat-num { background: linear-gradient(135deg, #00C882, #00E5A0); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }

        .stat-lbl {
            font-size: 13px;
            color: rgba(255,255,255,0.4);
        }

        /* ===== ALERTS ===== */
        .alert {
            padding: 14px 18px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .alert-danger {
            background: rgba(230,57,70,0.1);
            border: 1px solid rgba(230,57,70,0.25);
            color: #FF8C8C;
        }

        .alert-success {
            background: rgba(0,200,130,0.1);
            border: 1px solid rgba(0,200,130,0.25);
            color: #00C882;
        }

        /* ===== FORM SECTION ===== */
        .form-section {
            background: var(--dark2);
            border: 1px solid var(--border);
            border-radius: 22px;
            padding: 36px;
            margin-bottom: 36px;
            position: relative;
            overflow: hidden;
        }

        .form-section::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 3px;
            background: linear-gradient(90deg, #7C3AED, #E63946);
        }

        .form-section h2 {
            font-size: 20px;
            font-weight: 800;
            color: #fff;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
            margin-bottom: 16px;
        }

        .form-group label {
            font-size: 13px;
            font-weight: 700;
            color: rgba(255,255,255,0.5);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .input-wrap {
            position: relative;
        }

        .input-wrap .iicon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 16px;
            pointer-events: none;
            z-index: 1;
        }

        .input-wrap input {
            padding-left: 44px !important;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            background: rgba(255,255,255,0.04);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 12px;
            padding: 13px 16px;
            font-size: 14px;
            font-family: 'Space Grotesk', sans-serif;
            color: #fff;
            transition: all 0.25s;
            outline: none;
        }

        input[type="text"]::placeholder,
        input[type="email"]::placeholder,
        input[type="password"]::placeholder {
            color: rgba(255,255,255,0.2);
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus {
            border-color: rgba(124,58,237,0.5);
            background: rgba(124,58,237,0.06);
            box-shadow: 0 0 0 3px rgba(124,58,237,0.12);
        }

        .btn-add-agent {
            background: linear-gradient(135deg, #7C3AED, #E63946);
            color: #fff;
            border: none;
            padding: 14px 32px;
            border-radius: 14px;
            font-size: 15px;
            font-weight: 800;
            cursor: pointer;
            transition: all 0.3s;
            box-shadow: 0 8px 24px rgba(124,58,237,0.35);
            font-family: 'Space Grotesk', sans-serif;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 8px;
        }

        .btn-add-agent:hover {
            transform: translateY(-2px);
            box-shadow: 0 16px 40px rgba(124,58,237,0.5);
        }

        /* ===== TABLE WRAP ===== */
        .table-wrap {
            background: var(--dark2);
            border: 1px solid var(--border);
            border-radius: 22px;
            overflow: hidden;
            position: relative;
        }

        .table-wrap::before {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0;
            height: 3px;
            background: linear-gradient(90deg, #E63946, #FF6B35);
        }

        .table-header {
            padding: 22px 26px;
            border-bottom: 1px solid rgba(255,255,255,0.05);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .table-header h3 {
            font-size: 16px;
            font-weight: 800;
            color: #fff;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .table-count {
            background: rgba(230,57,70,0.1);
            border: 1px solid rgba(230,57,70,0.25);
            color: #FF8C8C;
            padding: 4px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
        }

        .data-table thead tr {
            background: rgba(124,58,237,0.06);
            border-bottom: 1px solid rgba(124,58,237,0.12);
        }

        .data-table thead th {
            padding: 14px 20px;
            font-size: 10px;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            color: rgba(255,255,255,0.25);
            text-align: left;
        }

        .data-table tbody td {
            padding: 16px 20px;
            border-bottom: 1px solid rgba(255,255,255,0.04);
            font-size: 14px;
            color: rgba(255,255,255,0.75);
        }

        .data-table tbody tr:last-child td { border-bottom: none; }

        .data-table tbody tr:hover td {
            background: rgba(124,58,237,0.04);
        }

        .agent-avatar {
            width: 36px; height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, #7C3AED, #E63946);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            margin-right: 10px;
            vertical-align: middle;
        }

        .agent-name {
            font-weight: 700;
            vertical-align: middle;
            color: #fff;
        }

        .id-badge {
            background: rgba(255,255,255,0.06);
            border: 1px solid rgba(255,255,255,0.08);
            padding: 3px 10px;
            border-radius: 6px;
            font-size: 12px;
            font-family: monospace;
            color: rgba(255,255,255,0.45);
        }

        .email-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(124,58,237,0.08);
            border: 1px solid rgba(124,58,237,0.15);
            padding: 4px 12px;
            border-radius: 8px;
            font-size: 13px;
            color: var(--purple-light);
        }

        .btn-danger-sm {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(230,57,70,0.1);
            border: 1px solid rgba(230,57,70,0.25);
            color: #FF8C8C;
            padding: 7px 14px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            font-family: 'Space Grotesk', sans-serif;
            transition: all 0.2s;
        }

        .btn-danger-sm:hover {
            background: rgba(230,57,70,0.2);
            transform: translateY(-1px);
        }

        /* ===== EMPTY STATE ===== */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            color: rgba(255,255,255,0.3);
        }

        .empty-state .empty-icon {
            font-size: 60px;
            margin-bottom: 16px;
            opacity: 0.5;
        }

        .empty-state .empty-title {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 8px;
        }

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
        <a href="${pageContext.request.contextPath}/jsp/admin/dashboard.jsp" class="active">Dashboard</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">🚪 Déconnexion</a>
    </div>
</nav>

<div class="container">

    <!-- HERO ADMIN -->
    <div class="admin-hero anim">
        <div>
            <div class="admin-badge">👑 ADMIN PANEL</div>
            <h1>Bonjour, <span><%= user.getNom() %> 👋</span></h1>
            <p>Tableau de bord Administration — Gérez les comptes Agents</p>
        </div>
    </div>

    <!-- STATS -->
    <div class="stats-row anim anim-d1">
        <div class="stat-box purple">
            <div class="stat-top">
                <div class="stat-icon purple">👨‍💼</div>
                <div class="stat-trend up">↑ Actifs</div>
            </div>
            <div class="stat-num">${listeAgents.size()}</div>
            <div class="stat-lbl">Agents enregistrés</div>
        </div>
        <div class="stat-box red">
            <div class="stat-top">
                <div class="stat-icon red">🚗</div>
                <div class="stat-trend up">↑ En ligne</div>
            </div>
            <div class="stat-num">—</div>
            <div class="stat-lbl">Véhicules gérés</div>
        </div>
        <div class="stat-box green">
            <div class="stat-top">
                <div class="stat-icon green">📋</div>
                <div class="stat-trend up">↑ Ce mois</div>
            </div>
            <div class="stat-num">—</div>
            <div class="stat-lbl">Réservations totales</div>
        </div>
    </div>

    <!-- FORM AJOUTER AGENT -->
    <div class="form-section anim anim-d2">
        <h2>➕ Ajouter un Agent</h2>

        <% if(request.getAttribute("erreur") != null){ %>
            <div class="alert alert-danger">⚠️ <%= request.getAttribute("erreur") %></div>
        <% } %>
        <% if(request.getParameter("success") != null){ %>
            <div class="alert alert-success">✅ Agent ajouté avec succès!</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/admin/addAgent" method="post">
            <div class="form-row">
                <div class="form-group">
                    <label>Nom</label>
                    <div class="input-wrap">
                        <span class="iicon">👤</span>
                        <input type="text" name="nom" placeholder="Nom de l'agent" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Prénom</label>
                    <div class="input-wrap">
                        <span class="iicon">✏️</span>
                        <input type="text" name="prenom" placeholder="Prénom de l'agent" required/>
                    </div>
                </div>
            </div>
            <div class="form-group">
                <label>Adresse Email</label>
                <div class="input-wrap">
                    <span class="iicon">📧</span>
                    <input type="email" name="email" placeholder="email@exemple.com" required/>
                </div>
            </div>
            <div class="form-group">
                <label>Mot de passe</label>
                <div class="input-wrap">
                    <span class="iicon">🔒</span>
                    <input type="password" name="motDePasse" placeholder="••••••••" required/>
                </div>
            </div>
            <button type="submit" class="btn-add-agent">
                ✅ Créer le compte Agent
            </button>
        </form>
    </div>

    <!-- TABLE AGENTS -->
    <div class="table-wrap anim anim-d3">
        <div class="table-header">
            <h3>👨‍💼 Liste des Agents</h3>
            <span class="table-count">${listeAgents.size()} agents</span>
        </div>
        <table class="data-table">
            <thead>
                <tr>
                    <th>#ID</th>
                    <th>Agent</th>
                    <th>Email</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="agent" items="${listeAgents}">
                    <tr>
                        <td><span class="id-badge">#${agent.idUtilisateur}</span></td>
                        <td>
                            <span class="agent-avatar">👤</span>
                            <span class="agent-name">${agent.nom} ${agent.prenom}</span>
                        </td>
                        <td>
                            <span class="email-pill">📧 ${agent.email}</span>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/admin/deleteAgent?id=${agent.idUtilisateur}"
                               class="btn-danger-sm"
                               onclick="return confirm('Supprimer cet agent ?')">
                                🗑️ Supprimer
                            </a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listeAgents}">
                    <tr>
                        <td colspan="4">
                            <div class="empty-state">
                                <div class="empty-icon">👥</div>
                                <div class="empty-title">Aucun agent pour le moment</div>
                                <div>Ajoutez votre premier agent ci-dessus</div>
                            </div>
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>

</div>

<footer>© 2026 <strong>LocationAuto</strong> — Tous droits réservés</footer>

</body>
</html>
