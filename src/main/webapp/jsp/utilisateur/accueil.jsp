<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.location.model.utilisateur"%>
<%
    utilisateur user = (utilisateur) session.getAttribute("utilisateur");
    if(user == null){
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accueil — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="nav-logo" href="#">
        <div class="nav-logo-box">🚗</div>
        <span class="nav-logo-name">LocationAuto</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue">Catalogue</a>
        <a href="${pageContext.request.contextPath}/reservation?action=list">Réservations</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">Déconnexion</a>
    </div>
</nav>

<div class="welcome-hero">
    <div class="welcome-hero-bg"></div>
    <div class="welcome-hero-overlay"></div>
    <div style="position:relative;z-index:2;max-width:700px;
                margin:0 auto;text-align:center;padding:0 20px;">
        <div class="hero-tag anim" style="display:inline-flex;">
            <div class="hero-dot"></div>
            Plateforme Premium
        </div>
        <h1 class="anim anim-d1" style="font-size:72px;font-weight:900;
            letter-spacing:-3px;line-height:1.0;margin-bottom:20px;">
            Bienvenue,<br/>
            <em style="font-style:normal;background:linear-gradient(135deg,#E63946,#FFD60A);
                -webkit-background-clip:text;-webkit-text-fill-color:transparent;">
                <%= user.getNom() %> !
            </em>
        </h1>
        <p class="anim anim-d2" style="font-size:18px;color:rgba(255,255,255,0.55);
            line-height:1.8;margin-bottom:44px;max-width:520px;margin-left:auto;margin-right:auto;">
            Trouvez la voiture idéale pour votre prochain voyage.
            Réservez en quelques clics, disponible 24h/24.
        </p>
        <div class="hero-actions anim anim-d3" style="justify-content:center;">
            <a href="${pageContext.request.contextPath}/voiture?action=catalogue"
               class="btn btn-red">🔍 Explorer le catalogue</a>
            <a href="${pageContext.request.contextPath}/reservation?action=list"
               class="btn btn-outline">📋 Mes réservations</a>
        </div>
        <div class="hero-numbers anim anim-d4" style="justify-content:center;">
            <div>
                <div class="hero-num">150+</div>
                <div class="hero-num-label">Véhicules disponibles</div>
            </div>
            <div>
                <div class="hero-num">2K+</div>
                <div class="hero-num-label">Clients satisfaits</div>
            </div>
            <div>
                <div class="hero-num">24/7</div>
                <div class="hero-num-label">Support disponible</div>
            </div>
        </div>
    </div>
</div>

<footer>© 2026 <strong>LocationAuto</strong> — Tous droits réservés</footer>

<script>
    window.addEventListener('scroll', () => {
        const bg = document.querySelector('.welcome-hero-bg');
        if(bg) bg.style.transform = `translateY(${window.scrollY * 0.4}px)`;
    });
</script>
</body>
</html>