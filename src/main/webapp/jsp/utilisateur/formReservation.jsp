<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.location.model.Voiture"%>
<%
    if(session.getAttribute("utilisateur") == null){
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    Voiture v = (Voiture) request.getAttribute("voiture");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Réservation — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="nav-logo" href="#">
        <div class="nav-logo-icon">🚗</div>
        <span class="nav-logo-name">LocationAuto</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue">Catalogue</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">Déconnexion</a>
    </div>
</nav>

<div class="container">
    <div class="page-hdr anim d1">
        <h1>📅 <span>Réserver</span> une voiture</h1>
        <p>Choisissez vos dates et confirmez votre réservation</p>
    </div>

    <% if(v != null){ %>
    <div class="res-info-card anim d2">
        <div class="res-car-ic">🚗</div>
        <div>
            <div class="res-car-nm"><%= v.getMarque() %> <%= v.getModele() %></div>
            <div style="color:rgba(255,255,255,0.5);font-size:14px;margin:4px 0 10px;">
                Année <%= v.getAnnee() %> •
                <%= v.getCouleur() %> •
                <%= v.getKilometrage() %> km
            </div>
            <div class="res-car-pr"><%= v.getPrixParJour() %> TND / jour</div>
        </div>
    </div>

    <div class="form-sec anim d3">
        <h2>📅 Choisissez vos dates</h2>
        <form action="${pageContext.request.contextPath}/reservation" method="post">
            <input type="hidden" name="idVoiture" value="<%= v.getIdVoiture() %>"/>

            <div class="form-row">
                <div class="form-group">
                    <label>Date de début</label>
                    <input type="date" name="dateDebut" required/>
                </div>
                <div class="form-group">
                    <label>Date de fin</label>
                    <input type="date" name="dateFin" required/>
                </div>
            </div>

            <div class="form-group">
                <label>Téléphone</label>
                <input type="tel" name="telephone"
                       placeholder="Ex: +216 XX XXX XXX" required/>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-fire">
                    ✅ Confirmer la réservation
                </button>
                <a href="${pageContext.request.contextPath}/voiture?action=catalogue"
                   class="btn btn-outline">Annuler</a>
            </div>
        </form>
    </div>
    <% } %>
</div>

<footer>© 2026 <strong>LocationAuto</strong> — Tous droits réservés</footer>
</body>
</html>