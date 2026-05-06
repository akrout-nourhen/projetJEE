<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Connexion — LocationAuto</title>
  <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
  <style>
    *, *::before, *::after { margin: 0; padding: 0; box-sizing: border-box; }

    body {
      font-family: 'Outfit', sans-serif;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      overflow: hidden;
      /* BACKGROUND VIVANT - dégradé de nuit urbaine */
      background:
        radial-gradient(ellipse 70% 60% at 8% 45%,  rgba(180,20,20,0.60) 0%, transparent 60%),
        radial-gradient(ellipse 50% 45% at 92% 18%,  rgba(220,80,10,0.50) 0%, transparent 55%),
        radial-gradient(ellipse 60% 55% at 55% 95%,  rgba(160,15,15,0.45) 0%, transparent 60%),
        radial-gradient(ellipse 40% 40% at 28% 8%,   rgba(200,60,0,0.35)  0%, transparent 50%),
        radial-gradient(ellipse 45% 40% at 78% 72%,  rgba(180,30,10,0.30) 0%, transparent 50%),
        linear-gradient(135deg, #1c0101 0%, #0e0e0e 45%, #180303 100%);
      animation: bgBreath 7s ease-in-out infinite alternate;
    }

    @keyframes bgBreath {
      0%   { filter: brightness(1)    saturate(1);   }
      100% { filter: brightness(1.18) saturate(1.35); }
    }

    /* Bokeh flottants CSS pur */
    body::before {
      content: '';
      position: fixed;
      inset: 0;
      pointer-events: none;
      background-image:
        radial-gradient(circle 100px at 12% 30%, rgba(239,68,68,0.22) 0%, transparent 70%),
        radial-gradient(circle  60px at 70% 55%, rgba(251,146,60,0.28) 0%, transparent 70%),
        radial-gradient(circle 140px at 50% 10%, rgba(220,38,38,0.14) 0%, transparent 70%),
        radial-gradient(circle  70px at 88% 82%, rgba(239,68,68,0.24) 0%, transparent 70%),
        radial-gradient(circle 110px at 22% 78%, rgba(234,88,12,0.18) 0%, transparent 70%),
        radial-gradient(circle  50px at 60% 38%, rgba(255,120,50,0.16) 0%, transparent 70%);
      animation: bokehDrift 12s ease-in-out infinite alternate;
      z-index: 0;
    }

    @keyframes bokehDrift {
      0%   { transform: translate(0,    0);    opacity: 0.7; }
      100% { transform: translate(12px, -8px); opacity: 1;   }
    }

    /* ===== CARTE ===== */
    .login-box {
      position: relative;
      z-index: 10;
      width: 420px;
      border-radius: 24px;
      overflow: hidden;
      border: 1px solid rgba(255,255,255,0.13);
      border-top-color: rgba(255,255,255,0.26);
      border-left-color: rgba(255,255,255,0.18);
      box-shadow:
        0 40px 100px rgba(0,0,0,0.75),
        0  0   80px rgba(239,68,68,0.12),
        inset 0  1px 0 rgba(255,255,255,0.14),
        inset 0 -1px 0 rgba(239,68,68,0.10);
      animation: fadeUp 0.75s cubic-bezier(0.22,1,0.36,1) forwards;
    }

    /* Image de fond de la carte uniquement */
    .login-box::before {
      content: '';
      position: absolute;
      inset: 0;
      background-image: url('${pageContext.request.contextPath}/images/imagelog.jpg');
      background-size: cover;
      background-position: center top;
      filter: brightness(0.28) saturate(1.3);
      z-index: 0;
    }

    /* Overlay dégradé sur la carte */
    .login-box::after {
      content: '';
      position: absolute;
      inset: 0;
      background: linear-gradient(
        160deg,
        rgba(25,0,0,0.55) 0%,
        rgba(160,20,20,0.18) 45%,
        rgba(0,0,0,0.50) 100%
      );
      z-index: 1;
    }

    .login-content {
      position: relative;
      z-index: 2;
      padding: 48px 40px;
    }

    @keyframes fadeUp {
      from { opacity: 0; transform: translateY(40px) scale(0.96); }
      to   { opacity: 1; transform: translateY(0)    scale(1);    }
    }

    .login-icon {
      font-size: 46px;
      text-align: center;
      margin-bottom: 10px;
      filter: drop-shadow(0 0 22px rgba(239,68,68,0.85));
    }

    .login-title {
      text-align: center;
      font-size: 26px;
      font-weight: 700;
      color: #ffffff;
      letter-spacing: -0.4px;
    }

    .login-subtitle {
      text-align: center;
      font-size: 14px;
      color: rgba(255,255,255,0.38);
      margin-top: 6px;
      margin-bottom: 38px;
    }

    .form-group { margin-bottom: 26px; }

    .form-group label {
      display: block;
      font-size: 10.5px;
      font-weight: 600;
      letter-spacing: 1.6px;
      text-transform: uppercase;
      color: rgba(255,255,255,0.42);
      margin-bottom: 10px;
    }

    /* ===== CHAMPS TRANSPARENTS AVEC LIGNE ===== */
    .form-group input {
      width: 100%;
      padding: 10px 2px 10px;
      font-family: 'Outfit', sans-serif;
      font-size: 15px;
      color: #ffffff;
      background: transparent;
      border: none;
      border-bottom: 1.5px solid rgba(255,255,255,0.20);
      border-radius: 0;
      outline: none;
      transition: border-color 0.3s;
      /* Neutralise l'autofill Chrome qui force un fond blanc */
      -webkit-box-shadow: 0 0 0 100px rgba(0,0,0,0.01) inset;
      -webkit-text-fill-color: #ffffff;
      caret-color: #ef4444;
    }

    .form-group input::placeholder {
      color: rgba(255,255,255,0.20);
    }

    .form-group input:focus {
      border-bottom-color: #ef4444;
    }

    /* Supprime toute surcharge autofill */
    .form-group input:-webkit-autofill,
    .form-group input:-webkit-autofill:hover,
    .form-group input:-webkit-autofill:focus {
      -webkit-box-shadow: 0 0 0 100px rgba(10,0,0,0.05) inset !important;
      -webkit-text-fill-color: #ffffff !important;
      transition: background-color 9999s ease 9999s;
    }

    /* BOUTON */
    .btn-login-submit {
      width: 100%;
      margin-top: 30px;
      padding: 14px;
      background: linear-gradient(135deg, #ef4444 0%, #b91c1c 100%);
      color: #fff;
      border: none;
      border-radius: 10px;
      font-family: 'Outfit', sans-serif;
      font-size: 15px;
      font-weight: 600;
      cursor: pointer;
      letter-spacing: 0.3px;
      transition: all 0.22s ease;
      box-shadow: 0 8px 28px rgba(239,68,68,0.45);
    }

    .btn-login-submit:hover {
      transform: translateY(-2px);
      box-shadow: 0 14px 36px rgba(239,68,68,0.55);
    }

    .login-link {
      text-align: center;
      margin-top: 24px;
      font-size: 13px;
      color: rgba(255,255,255,0.28);
    }

    .login-link a {
      color: #ef4444;
      text-decoration: none;
      font-weight: 600;
      margin-left: 4px;
    }

    .login-link a:hover { text-decoration: underline; }

    .alert {
      padding: 10px 14px;
      border-radius: 8px;
      font-size: 13px;
      margin-bottom: 18px;
    }
    .alert-danger  { background: rgba(239,68,68,0.15); color: #fca5a5; border: 1px solid rgba(239,68,68,0.30); }
    .alert-success { background: rgba(34,197,94,0.15);  color: #86efac; border: 1px solid rgba(34,197,94,0.30);  }
  </style>
</head>
<body>

  <div class="login-box">
    <div class="login-content">

      <div class="login-icon">🚗</div>
      <div class="login-title">LocationAuto</div>
      <div class="login-subtitle">Connectez-vous à votre compte</div>

      <% if(request.getAttribute("erreur") != null){ %>
        <div class="alert alert-danger">⚠️ <%= request.getAttribute("erreur") %></div>
      <% } %>
      <% if(request.getAttribute("succes") != null){ %>
        <div class="alert alert-success">✅ <%= request.getAttribute("succes") %></div>
      <% } %>

      <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="form-group">
          <label>Adresse email</label>
          <input type="email" name="email" placeholder="exemple@email.com" required/>
        </div>
        <div class="form-group">
          <label>Mot de passe</label>
          <input type="password" name="motDePasse" placeholder="••••••••••" required/>
        </div>
        <button type="submit" class="btn-login-submit">Se connecter →</button>
      </form>

      <div class="login-link">
        Pas encore de compte ?
        <a href="${pageContext.request.contextPath}/inscription">S'inscrire gratuitement</a>
      </div>

    </div>
  </div>

</body>
</html>