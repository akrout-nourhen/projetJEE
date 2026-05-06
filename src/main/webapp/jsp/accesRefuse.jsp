<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accès Refusé — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="access-denied anim">
    <div class="access-denied-icon">🚫</div>
    <h1>Accès Refusé</h1>
    <p>Vous n'avez pas les droits pour accéder à cette page.</p>
    <a href="${pageContext.request.contextPath}/login" class="btn btn-red">
        Retour à l'accueil
    </a>
</div>
</body>
</html>