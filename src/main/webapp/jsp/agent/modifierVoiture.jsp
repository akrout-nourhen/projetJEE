<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.location.model.*,java.util.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    utilisateur user = (utilisateur) session.getAttribute("utilisateur");
    if (user == null || !user.getTypeUser().equals("AGENT")) {
        response.sendRedirect(request.getContextPath() + "/jsp/accesRefuse.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modifier une Voiture</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<nav class="navbar">
    <a href="#" class="logo">🚗 LocationAuto</a>
    <div>
        <a href="${pageContext.request.contextPath}/voiture?action=list">← Retour liste</a>
        <a href="${pageContext.request.contextPath}/logout" style="color:#e94560;">Déconnexion</a>
    </div>
</nav>

<div class="container">
    <div class="card" style="max-width:600px; margin:0 auto;">

        <h2 style="margin-bottom:24px; color:#1a1a2e;">✏️ Modifier la Voiture</h2>

        <form action="${pageContext.request.contextPath}/voiture" method="post">
            <input type="hidden" name="action" value="update" />
            <input type="hidden" name="idVoiture" value="${voiture.idVoiture}" />

            <div class="form-group">
                <label>Catégorie</label>
                <select name="idCategorie" required>
                    <c:forEach var="cat" items="${listeCategories}">
                        <option value="${cat.idCategorie}"
                            <c:if test="${cat.idCategorie == voiture.idCategorie}">selected</c:if>>
                            ${cat.nom}
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label>Marque</label>
                <input type="text" name="marque" value="${voiture.marque}" required />
            </div>

            <div class="form-group">
                <label>Modèle</label>
                <input type="text" name="modele" value="${voiture.modele}" required />
            </div>

            <div class="form-group">
                <label>Année</label>
                <input type="number" name="annee" value="${voiture.annee}" required />
            </div>

            <div class="form-group">
                <label>Couleur</label>
                <input type="text" name="couleur" value="${voiture.couleur}" />
            </div>

            <div class="form-group">
                <label>Kilométrage</label>
                <input type="number" name="kilometrage" value="${voiture.kilometrage}" />
            </div>

            <div class="form-group">
                <label>Prix par jour (TND)</label>
                <input type="number" step="0.01" name="prixParJour"
                       value="${voiture.prixParJour}" required />
            </div>

            <div class="form-group">
                <label>Image (URL)</label>
                <input type="text" name="image" value="${voiture.image}" />
            </div>

            <div class="form-group">
                <label>
                    <input type="checkbox" name="disponibilite"
                        <c:if test="${voiture.disponibilite}">checked</c:if> />
                    Disponible
                </label>
            </div>

            <button type="submit" class="btn btn-success" style="width:100%; padding:12px;">
                💾 Enregistrer
            </button>

        </form>
    </div>
</div>

<footer>© 2025 LocationAuto</footer>
</body>
</html>