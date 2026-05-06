<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter Voiture</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar">
    <a class="logo" href="#">🚗 LocationAuto</a>
    <div>
        <a href="${pageContext.request.contextPath}/voiture?action=list">Voitures</a>
        <a href="${pageContext.request.contextPath}/logout" style="color:#e94560;">Déconnexion</a>
    </div>
</nav>
<div class="container">
    <div class="card" style="max-width:600px;margin:auto;">
        <h2 style="margin-bottom:20px;">➕ Ajouter une Voiture</h2>
        <form action="${pageContext.request.contextPath}/voiture" method="post">
            <input type="hidden" name="action" value="add"/>
            <div class="form-group">
                <label>Catégorie</label>
                <select name="idCategorie" required>
                    <c:forEach var="cat" items="${listeCategories}">
                        <option value="${cat.idCategorie}">${cat.nom}</option>
                    </c:forEach>
                </select>
            </div>
            <div class="form-group">
                <label>Marque</label>
                <input type="text" name="marque" required placeholder="Ex: Renault"/>
            </div>
            <div class="form-group">
                <label>Modèle</label>
                <input type="text" name="modele" required placeholder="Ex: Clio"/>
            </div>
            <div class="form-group">
                <label>Année</label>
                <input type="number" name="annee" required placeholder="2023"/>
            </div>
            <div class="form-group">
                <label>Couleur</label>
                <input type="text" name="couleur" placeholder="Ex: Rouge"/>
            </div>
            <div class="form-group">
                <label>Kilométrage</label>
                <input type="number" name="kilometrage" placeholder="0"/>
            </div>
            <div class="form-group">
                <label>Prix par jour (TND)</label>
                <input type="number" step="0.01" name="prixParJour" required placeholder="100.00"/>
            </div>
            <div class="form-group">
                <label>Image (URL)</label>
                <input type="text" name="image" placeholder="http://..."/>
            </div>
            <button type="submit" class="btn btn-primary" style="width:100%;padding:12px;">
                ➕ Ajouter
            </button>
            <a href="${pageContext.request.contextPath}/voiture?action=list"
               class="btn btn-secondary" style="width:100%;padding:12px;margin-top:10px;text-align:center;">
                Annuler
            </a>
        </form>
    </div>
</div>
</body>
</html> 