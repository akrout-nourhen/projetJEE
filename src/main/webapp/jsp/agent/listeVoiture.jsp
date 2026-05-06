<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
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
    <title>Liste Voitures</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="logo" href="#">🚗 LocationAuto</a>
    <div>
        <a href="${pageContext.request.contextPath}/jsp/agent/dashboard.jsp">Dashboard</a>
        <a href="${pageContext.request.contextPath}/categorie?action=list">Catégories</a>
        <a href="${pageContext.request.contextPath}/logout" style="color:#e94560;">Déconnexion</a>
    </div>
</nav>
<div class="container">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:20px;">
        <h2>🚗 Liste des Voitures</h2>
        <a href="${pageContext.request.contextPath}/voiture?action=form"
           class="btn btn-primary">+ Ajouter</a>
    </div>
    <table>
        <thead>
            <tr>
                <th>ID</th><th>Marque</th><th>Modèle</th>
                <th>Année</th><th>Prix/Jour</th>
                <th>Disponible</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="v" items="${listeVoitures}">
                <tr>
                    <td>${v.idVoiture}</td>
                    <td>${v.marque}</td>
                    <td>${v.modele}</td>
                    <td>${v.annee}</td>
                    <td>${v.prixParJour} TND</td>
                    <td>
                        <c:if test="${v.disponibilite}">
                            <span class="badge badge-success">Oui</span>
                        </c:if>
                        <c:if test="${!v.disponibilite}">
                            <span class="badge badge-danger">Non</span>
                        </c:if>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/voiture?action=edit&id=${v.idVoiture}"
                           class="btn btn-warning">Modifier</a>
                        <a href="${pageContext.request.contextPath}/voiture?action=delete&id=${v.idVoiture}"
                           class="btn btn-danger"
                           onclick="return confirm('Supprimer cette voiture ?')">Supprimer</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>