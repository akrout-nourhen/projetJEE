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
    <title>Catalogue — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
  html, body {
    background-color: #060608 !important;
    min-height: 100vh;
    overflow-x: hidden;
  }

  
  body::before {
    content: '';
    position: fixed;
    inset: 0;
    background:
      radial-gradient(ellipse 80% 55% at 15% 25%, rgba(255,34,0,0.30) 0%, transparent 50%),
      radial-gradient(ellipse 65% 70% at 85% 75%, rgba(255,102,0,0.25) 0%, transparent 50%),
      radial-gradient(ellipse 50% 60% at 50% 95%, rgba(255,179,0,0.20) 0%, transparent 50%),
      radial-gradient(ellipse 40% 40% at 75% 8%,  rgba(204,0,51,0.20)  0%, transparent 45%),
      radial-gradient(ellipse 35% 45% at 20% 85%, rgba(153,17,0,0.18)  0%, transparent 45%),
      #060608;
    z-index: 0;
    animation: engineRevv 7s ease-in-out infinite alternate;
  }

  @keyframes engineRevv {
    0% {
      background:
        radial-gradient(ellipse 80% 55% at 15% 25%, rgba(255,34,0,0.30) 0%, transparent 50%),
        radial-gradient(ellipse 65% 70% at 85% 75%, rgba(255,102,0,0.25) 0%, transparent 50%),
        radial-gradient(ellipse 50% 60% at 50% 95%, rgba(255,179,0,0.20) 0%, transparent 50%),
        radial-gradient(ellipse 40% 40% at 75% 8%,  rgba(204,0,51,0.20)  0%, transparent 45%),
        #060608;
    }
    50% {
      background:
        radial-gradient(ellipse 80% 55% at 80% 20%, rgba(255,51,0,0.28) 0%, transparent 50%),
        radial-gradient(ellipse 65% 70% at 20% 80%, rgba(255,140,0,0.25) 0%, transparent 50%),
        radial-gradient(ellipse 50% 60% at 60% 50%, rgba(255,194,0,0.18) 0%, transparent 50%),
        radial-gradient(ellipse 40% 40% at 30% 5%,  rgba(255,0,68,0.22)  0%, transparent 45%),
        #060608;
    }
    100% {
      background:
        radial-gradient(ellipse 80% 55% at 50% 90%, rgba(255,34,0,0.26) 0%, transparent 50%),
        radial-gradient(ellipse 65% 70% at 10% 30%, rgba(255,80,0,0.22) 0%, transparent 50%),
        radial-gradient(ellipse 50% 60% at 80% 40%, rgba(255,160,0,0.20) 0%, transparent 50%),
        radial-gradient(ellipse 40% 40% at 60% 5%,  rgba(180,0,30,0.18)  0%, transparent 45%),
        #060608;
    }
  }

  /* خطوط السرعة — الغرilles */
  body::after {
    content: '';
    position: fixed;
    inset: 0;
    background-image:
      linear-gradient(rgba(255,60,0,0.03) 1px, transparent 1px),
      linear-gradient(90deg, rgba(255,60,0,0.03) 1px, transparent 1px);
    background-size: 50px 50px;
    z-index: 0;
    pointer-events: none;
  }

  /* كل المحتوى فوق الخلفية */
  .navbar, .container, footer {
    position: relative;
    z-index: 2;
  }

  /* أنيميشن الظهور */
  .anim, .anim-d1, .anim-d2, .anim-d3 {
    opacity: 1 !important;
    transform: translateY(0) !important;
    animation: fadeUp 0.5s ease forwards !important;
  }
  .anim-d1 { animation-delay: 0.1s !important; }
  .anim-d2 { animation-delay: 0.2s !important; }
  .anim-d3 { animation-delay: 0.3s !important; }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(20px); }
    to   { opacity: 1; transform: translateY(0); }
  }

  /* Tabs وButtons كما هي */
  .couleur-btns { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 28px; }
  .couleur-btn {
    display: inline-flex; align-items: center; gap: 8px;
    padding: 8px 18px; border-radius: 50px; font-size: 13px;
    font-weight: 700; cursor: pointer; text-decoration: none;
    border: 2px solid transparent; transition: all 0.25s;
  }
  .couleur-btn:hover { transform: translateY(-2px); filter: brightness(1.2); }
  .couleur-btn.active { border-color: #FF4400; transform: translateY(-2px); }
  .couleur-btn-all {
    background: rgba(255,68,0,0.08); color: #fff;
    border: 2px solid rgba(255,68,0,0.25);
  }
  .couleur-btn-all:hover { background: rgba(255,68,0,0.15); }
  .couleur-btn-all.active { border-color: #FF4400; background: rgba(255,68,0,0.15); }
  .couleur-dot { width: 12px; height: 12px; border-radius: 50%; display: inline-block; }

  .cat-tabs { display: flex; gap: 10px; flex-wrap: wrap; margin-bottom: 24px; }
  .cat-tab {
    display: inline-flex; align-items: center; gap: 8px;
    padding: 10px 22px; border-radius: 50px; font-size: 14px;
    font-weight: 700; cursor: pointer; text-decoration: none;
    border: 2px solid rgba(255,68,0,0.15);
    background: rgba(255,68,0,0.04);
    color: rgba(255,255,255,0.6);
    transition: all 0.25s;
  }
  .cat-tab:hover {
    background: rgba(255,68,0,0.12);
    border-color: rgba(255,68,0,0.4);
    color: #fff; transform: translateY(-2px);
  }
  .cat-tab.active {
    background: linear-gradient(135deg, #FF2200, #FF8C00);
    border-color: transparent; color: #fff;
    box-shadow: 0 6px 20px rgba(255,68,0,0.45);
    transform: translateY(-2px);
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
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue" class="active">Catalogue</a>
        <a href="${pageContext.request.contextPath}/reservation?action=list">Réservations</a>
        <a href="${pageContext.request.contextPath}/logout" class="logout">Déconnexion</a>
    </div>
</nav>

<div class="container">
    <div class="page-header anim">
        <h1>Catalogue des <span>Véhicules</span></h1>
        <p>Filtrez parmi nos véhicules et trouvez celui qui vous correspond</p>
    </div>

    <!-- Category tabs -->
    <div class="cat-tabs anim">
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue"
           class="cat-tab ${empty param.idCategorie || param.idCategorie == '0' ? 'active' : ''}">
            🚗 Tous
        </a>
        <c:forEach var="cat" items="${listeCategories}">
            <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${cat.idCategorie}"
               class="cat-tab ${param.idCategorie == cat.idCategorie ? 'active' : ''}">
                <c:choose>
                    <c:when test="${cat.nom == 'Moto'}">🏍️</c:when>
                    <c:when test="${cat.nom == 'Trottinette Electrique'}">🛴</c:when>
                    <c:when test="${cat.nom == 'Quad'}">🏎️</c:when>
                    <c:when test="${cat.nom == 'Luxe'}">💎</c:when>
                    <c:when test="${cat.nom == 'SUV'}">🚙</c:when>
                    <c:when test="${cat.nom == 'Utilitaire'}">🚐</c:when>
                    <c:when test="${cat.nom == 'Berline'}">🚘</c:when>
                    <c:when test="${cat.nom == 'Citadine'}">🚗</c:when>
                    <c:otherwise>🚗</c:otherwise>
                </c:choose>
                ${cat.nom}
            </a>
        </c:forEach>
    </div>

    <!-- Filter bar -->
    <form action="${pageContext.request.contextPath}/voiture"
          method="get" class="filter-bar anim anim-d1">
        <input type="hidden" name="action" value="catalogue"/>
        <input type="hidden" name="couleur" value="${param.couleur}"/>
        <input type="hidden" name="idCategorie" value="${param.idCategorie}"/>
        <div class="filter-group">
            <label>Marque</label>
            <input type="text" name="marque"
                   value="${param.marque}" placeholder="Ex: Renault"/>
        </div>
        <div class="filter-group">
            <label>Prix min (TND)</label>
            <input type="number" name="prixMin"
                   value="${param.prixMin}" placeholder="0"/>
        </div>
        <div class="filter-group">
            <label>Prix max (TND)</label>
            <input type="number" name="prixMax"
                   value="${param.prixMax}" placeholder="500"/>
        </div>
        <div class="filter-group">
            <label>Année</label>
            <input type="number" name="annee"
                   value="${param.annee}" placeholder="2023"/>
        </div>
        <button type="submit" class="btn btn-red btn-sm">🔍 Filtrer</button>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue"
           class="btn btn-outline btn-sm">✖ Reset</a>
    </form>

    <!-- Boutons couleur -->
    <div class="couleur-btns anim anim-d2">
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}"
           class="couleur-btn couleur-btn-all ${empty param.couleur ? 'active' : ''}">
            🎨 Toutes
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Rouge"
           class="couleur-btn couleur-Rouge ${param.couleur == 'Rouge' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#FF4444;"></span> Rouge
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Blanc"
           class="couleur-btn couleur-Blanc ${param.couleur == 'Blanc' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#FFFFFF;border:1px solid rgba(255,255,255,0.3);"></span> Blanc
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Noir"
           class="couleur-btn couleur-Noir ${param.couleur == 'Noir' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#333;border:1px solid rgba(255,255,255,0.2);"></span> Noir
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Gris"
           class="couleur-btn couleur-Gris ${param.couleur == 'Gris' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#888;"></span> Gris
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Bleu"
           class="couleur-btn couleur-Bleu ${param.couleur == 'Bleu' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#4488FF;"></span> Bleu
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Vert"
           class="couleur-btn couleur-Vert ${param.couleur == 'Vert' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#44CC77;"></span> Vert
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Jaune"
           class="couleur-btn couleur-Jaune ${param.couleur == 'Jaune' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#FFD700;"></span> Jaune
        </a>
        <a href="${pageContext.request.contextPath}/voiture?action=catalogue&idCategorie=${param.idCategorie}&couleur=Orange"
           class="couleur-btn couleur-Orange ${param.couleur == 'Orange' ? 'active' : ''}">
            <span class="couleur-dot" style="background:#FF8C00;"></span> Orange
        </a>
    </div>

    <div class="cars-grid">
        <c:forEach var="v" items="${listeVoitures}">
            <div class="car-card anim">
                <div class="car-img-area">
                    <c:choose>
                        <c:when test="${not empty v.image}">
                            <img src="${pageContext.request.contextPath}/images/${v.image}"
                                 alt="${v.marque} ${v.modele}"/>
                            <div class="car-img-overlay"></div>
                        </c:when>
                        <c:otherwise>
                            <div class="car-img-fallback">
                                <c:choose>
                                    <c:when test="${v.marque == 'Mercedes' or v.marque == 'BMW'}">🏎️</c:when>
                                    <c:when test="${v.marque == 'Yamaha' or v.marque == 'Honda' or v.marque == 'Kawasaki'}">🏍️</c:when>
                                    <c:when test="${v.marque == 'Xiaomi' or v.marque == 'Segway' or v.marque == 'Kaabo'}">🛴</c:when>
                                    <c:when test="${v.marque == 'Can-Am' or v.marque == 'Polaris'}">🏎️</c:when>
                                    <c:when test="${v.marque == 'Hyundai' or v.marque == 'Kia'}">🚙</c:when>
                                    <c:otherwise>🚗</c:otherwise>
                                </c:choose>
                            </div>
                        </c:otherwise>
                    </c:choose>
                    <div class="car-badge">${v.marque}</div>
                    <div class="car-status"></div>
                </div>
                <div class="car-body">
                    <div class="car-name">${v.marque} ${v.modele}</div>
                    <div class="car-meta">Année ${v.annee}</div>
                    <div class="car-specs">
                        <div class="spec-pill couleur-${v.couleur}">🎨 ${v.couleur}</div>
                        <div class="spec-pill">🛣️ ${v.kilometrage} km</div>
                    </div>
                    <div class="car-bottom">
                        <div>
                            <div class="car-price-main">${v.prixParJour} TND</div>
                            <div class="car-price-sub">par jour</div>
                        </div>
                        <a href="${pageContext.request.contextPath}/reservation?action=form&idVoiture=${v.idVoiture}"
                           class="btn-book">Réserver →</a>
                    </div>
                </div>
            </div>
        </c:forEach>

        <c:if test="${empty listeVoitures}">
            <div style="grid-column:1/-1;text-align:center;
                        padding:100px 20px;color:var(--text-muted);">
                <div style="font-size:72px;margin-bottom:20px;">🔍</div>
                <div style="font-size:22px;font-weight:800;margin-bottom:8px;">
                    Aucune voiture trouvée
                </div>
                <p style="font-size:15px;">Modifiez vos critères de recherche</p>
            </div>
        </c:if>
    </div>
</div>

<footer>© 2026 <strong>LocationAuto</strong> — Tous droits réservés</footer>
</body>
</html>