<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%
    if(session.getAttribute("utilisateur") == null){
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mes Réservations — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');

    html, body {
        min-height: 100vh;
        background: #050508 !important;
        overflow-x: hidden;
    }

    /* ===== FOND PRINCIPAL ANIMÉ ===== */
    body::before {
        content: '';
        position: fixed;
        inset: 0;
        background:
            radial-gradient(ellipse 80% 60% at 10% 20%, rgba(230,57,70,0.22) 0%, transparent 60%),
            radial-gradient(ellipse 60% 80% at 90% 80%, rgba(150,30,220,0.18) 0%, transparent 55%),
            radial-gradient(ellipse 70% 50% at 50% 50%, rgba(255,107,53,0.08) 0%, transparent 65%),
            radial-gradient(ellipse 40% 40% at 80% 10%, rgba(255,215,0,0.1) 0%, transparent 50%),
            #050508;
        z-index: 0;
        animation: auroraShift 12s ease-in-out infinite alternate;
    }

    @keyframes auroraShift {
        0%   {
            background:
                radial-gradient(ellipse 80% 60% at 10% 20%, rgba(230,57,70,0.22) 0%, transparent 60%),
                radial-gradient(ellipse 60% 80% at 90% 80%, rgba(150,30,220,0.18) 0%, transparent 55%),
                radial-gradient(ellipse 70% 50% at 50% 50%, rgba(255,107,53,0.08) 0%, transparent 65%),
                radial-gradient(ellipse 40% 40% at 80% 10%, rgba(255,215,0,0.1) 0%, transparent 50%),
                #050508;
        }
        50%  {
            background:
                radial-gradient(ellipse 80% 60% at 90% 10%, rgba(230,57,70,0.2) 0%, transparent 60%),
                radial-gradient(ellipse 60% 80% at 10% 90%, rgba(150,30,220,0.2) 0%, transparent 55%),
                radial-gradient(ellipse 70% 50% at 60% 40%, rgba(255,107,53,0.1) 0%, transparent 65%),
                radial-gradient(ellipse 40% 40% at 20% 60%, rgba(255,215,0,0.12) 0%, transparent 50%),
                #050508;
        }
        100% {
            background:
                radial-gradient(ellipse 80% 60% at 50% 90%, rgba(230,57,70,0.18) 0%, transparent 60%),
                radial-gradient(ellipse 60% 80% at 50% 10%, rgba(150,30,220,0.15) 0%, transparent 55%),
                radial-gradient(ellipse 70% 50% at 20% 30%, rgba(255,107,53,0.12) 0%, transparent 65%),
                radial-gradient(ellipse 40% 40% at 70% 70%, rgba(255,215,0,0.08) 0%, transparent 50%),
                #050508;
        }
    }

    /* ===== GRILLE SUBTILE ===== */
    body::after {
        content: '';
        position: fixed;
        inset: 0;
        background-image:
            linear-gradient(rgba(255,255,255,0.015) 1px, transparent 1px),
            linear-gradient(90deg, rgba(255,255,255,0.015) 1px, transparent 1px);
        background-size: 60px 60px;
        z-index: 0;
        pointer-events: none;
    }

    .navbar, .container, footer {
        position: relative;
        z-index: 2;
    }

    /* ===== NAVBAR GLOW ===== */
    .navbar {
        border-bottom: 1px solid rgba(230,57,70,0.2) !important;
        box-shadow: 0 1px 40px rgba(230,57,70,0.08) !important;
    }

    /* ===== TITRE GRADIENT ===== */
    .page-header h1 {
        text-shadow: 0 0 60px rgba(230,57,70,0.3);
    }

    .page-header h1 span {
        background: linear-gradient(135deg, #E63946 0%, #FF6B35 40%, #FFD700 100%) !important;
        -webkit-background-clip: text !important;
        -webkit-text-fill-color: transparent !important;
        background-clip: text !important;
        filter: drop-shadow(0 0 20px rgba(230,57,70,0.4));
    }

    /* ===== LIGNE LUMINEUSE ANIMÉE ===== */
    .page-header::after {
        content: '';
        display: block;
        margin-top: 24px;
        height: 1px;
        background: linear-gradient(90deg,
            transparent 0%,
            rgba(230,57,70,0.8) 20%,
            rgba(255,215,0,0.8) 50%,
            rgba(150,30,220,0.8) 80%,
            transparent 100%
        );
        animation: shimmer 3s ease-in-out infinite;
        border-radius: 2px;
    }

    @keyframes shimmer {
        0%, 100% { opacity: 0.4; transform: scaleX(0.6); }
        50%       { opacity: 1;   transform: scaleX(1); }
    }

    /* ===== TABLE GLOW ===== */
    .table-wrap {
        border: 1px solid rgba(230,57,70,0.15) !important;
        box-shadow:
            0 0 0 1px rgba(230,57,70,0.05),
            0 20px 60px rgba(0,0,0,0.6),
            0 0 100px rgba(230,57,70,0.06),
            inset 0 1px 0 rgba(255,255,255,0.04) !important;
        backdrop-filter: blur(20px) !important;
        background: rgba(12,12,20,0.85) !important;
    }

    /* ===== ORBES FLOTTANTS ===== */
    .container::before {
        content: '';
        position: absolute;
        width: 500px;
        height: 500px;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(230,57,70,0.06) 0%, transparent 70%);
        top: -100px;
        right: -150px;
        pointer-events: none;
        animation: orbFloat 8s ease-in-out infinite;
    }

    .container::after {
        content: '';
        position: absolute;
        width: 400px;
        height: 400px;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(150,30,220,0.06) 0%, transparent 70%);
        bottom: 50px;
        left: -100px;
        pointer-events: none;
        animation: orbFloat 10s ease-in-out infinite reverse;
    }

    @keyframes orbFloat {
        0%, 100% { transform: translateY(0px) scale(1); }
        50%       { transform: translateY(-30px) scale(1.05); }
    }

    /* ===== ANIMATIONS ===== */
    .anim, .anim-d1, .anim-d2, .anim-d3 {
        opacity: 1 !important;
        transform: translateY(0) !important;
        animation: fadeUp 0.6s ease forwards !important;
    }

    .anim-d1 { animation-delay: 0.1s !important; }
    .anim-d2 { animation-delay: 0.2s !important; }
    .anim-d3 { animation-delay: 0.3s !important; }

    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(24px); }
        to   { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
<nav class="navbar">
    <a class="nav-logo" href="#">
        <div class="nav-logo-box">🚗</div>
        <span class="nav-logo-name">LocationAuto</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue">Catalogue</a>
        <a href="${pageContext.request.contextPath}/reservation?action=list" class="active">Réservations</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">Déconnexion</a>
    </div>
</nav>

<div class="container">
    <div class="page-header anim">
        <h1>Mes <span>Réservations</span></h1>
        <p>Consultez et gérez toutes vos réservations</p>
    </div>

    <div class="table-wrap anim anim-d1">
        <table class="data-table">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Voiture</th>
                    <th>Date début</th>
                    <th>Date fin</th>
                    <th>Montant</th>
                    <th>Statut</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="r" items="${listeReservations}">
                    <tr>
                        <td style="color:var(--text-muted);font-weight:600;">
                            #${r.idReservation}
                        </td>
                        <td style="font-weight:700;">🚗 Voiture #${r.idVoiture}</td>
                        <td>${r.dateDebut}</td>
                        <td>${r.dateFin}</td>
                        <td style="font-weight:800;color:#FFD60A;">
                            ${r.montantTotal} TND
                        </td>
                        <td>
                            <c:if test="${r.statut == 'EN_ATTENTE'}">
                                <span class="badge badge-pending">En attente</span>
                            </c:if>
                            <c:if test="${r.statut == 'CONFIRMEE'}">
                                <span class="badge badge-confirmed">Confirmée</span>
                            </c:if>
                            <c:if test="${r.statut == 'ANNULEE'}">
                                <span class="badge badge-cancelled">Annulée</span>
                            </c:if>
                        </td>
                        <td>
                            <c:if test="${r.statut == 'EN_ATTENTE'}">
                                <a href="${pageContext.request.contextPath}/reservation?action=annuler&id=${r.idReservation}"
                                   class="btn-danger-sm"
                                   onclick="return confirm('Annuler cette réservation ?')">
                                    Annuler
                                </a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty listeReservations}">
                    <tr>
                        <td colspan="7"
                            style="text-align:center;padding:70px;color:var(--text-muted);">
                            <div style="font-size:52px;margin-bottom:16px;">📋</div>
                            <div style="font-size:17px;font-weight:700;">
                                Aucune réservation trouvée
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