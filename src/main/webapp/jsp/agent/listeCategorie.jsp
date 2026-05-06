<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Catégories</title>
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
    <h2 style="margin-bottom:20px;">📂 Gestion des Catégories</h2>

    <!-- Formulaire ajout -->
    <div class="card" style="max-width:500px;margin-bottom:30px;">
        <h3 style="margin-bottom:16px;">Ajouter une catégorie</h3>
        <form action="${pageContext.request.contextPath}/categorie" method="post">
            <div class="form-group">
                <label>Nom</label>
                <input type="text" name="nom" required placeholder="Ex: SUV"/>
            </div>
            <div class="form-group">
                <label>Description</label>
                <textarea name="description" rows="3"
                          placeholder="Description..."></textarea>
            </div>
            <button type="submit" class="btn btn-primary">➕ Ajouter</button>
        </form>
    </div>

    <!-- Liste catégories -->
    <table>
        <thead>
            <tr><th>ID</th><th>Nom</th><th>Description</th><th>Action</th></tr>
        </thead>
        <tbody>
            <c:forEach var="cat" items="${listeCategories}">
                <tr>
                    <td>${cat.idCategorie}</td>
                    <td>${cat.nom}</td>
                    <td>${cat.description}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/categorie?action=delete&id=${cat.idCategorie}"
                           class="btn btn-danger"
                           onclick="return confirm('Supprimer cette catégorie ?')">
                            Supprimer
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>
</body>
</html>