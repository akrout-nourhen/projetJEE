<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Inscription — LocationAuto</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .login-box { max-width: 500px; }

        .input-icon-wrap {
            position: relative;
        }
        .input-icon-wrap span {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 17px;
            pointer-events: none;
        }
        .input-icon-wrap input {
            padding-left: 46px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 6px 0;
            color: rgba(255,255,255,0.2);
            font-size: 12px;
            font-weight: 600;
            letter-spacing: 1px;
        }
        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: rgba(255,255,255,0.08);
        }

        .strength-bar {
            display: flex;
            gap: 4px;
            margin-top: 8px;
        }
        .strength-bar span {
            flex: 1;
            height: 3px;
            border-radius: 2px;
            background: rgba(255,255,255,0.08);
            transition: background 0.3s;
        }
        .strength-label {
            font-size: 11px;
            color: rgba(255,255,255,0.3);
            margin-top: 5px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        .login-icon {
            background: linear-gradient(135deg, #7C3AED, #E63946) !important;
            box-shadow: 0 12px 40px rgba(124,58,237,0.45) !important;
        }

        .login-title {
            font-size: 28px !important;
            font-weight: 900 !important;
            letter-spacing: -0.5px;
        }

        .btn-login-submit {
            background: linear-gradient(135deg, #7C3AED, #E63946) !important;
            box-shadow: 0 8px 28px rgba(124,58,237,0.38) !important;
            font-size: 15px !important;
            letter-spacing: 0.5px;
        }
        .btn-login-submit:hover {
            box-shadow: 0 16px 48px rgba(124,58,237,0.55) !important;
        }

        .terms {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            margin: 4px 0 18px;
            font-size: 13px;
            color: rgba(255,255,255,0.45);
            line-height: 1.5;
        }
        .terms input[type="checkbox"] {
            width: 16px;
            height: 16px;
            margin-top: 2px;
            accent-color: #7C3AED;
            cursor: pointer;
            flex-shrink: 0;
        }
        .terms a {
            color: #A78BFA;
            text-decoration: none;
            font-weight: 600;
        }
        .terms a:hover { color: #E63946; }

        .login-link a { color: #A78BFA !important; }
        .login-link a:hover { color: #E63946 !important; }

        .avatar-row {
            display: flex;
            justify-content: center;
            gap: 14px;
            margin-bottom: 24px;
        }
        .avatar-pick {
            width: 52px; height: 52px;
            border-radius: 50%;
            border: 2px solid rgba(255,255,255,0.1);
            font-size: 26px;
            display: flex; align-items: center; justify-content: center;
            cursor: pointer;
            transition: all 0.25s;
            background: rgba(255,255,255,0.04);
        }
        .avatar-pick:hover, .avatar-pick.selected {
            border-color: #7C3AED;
            background: rgba(124,58,237,0.15);
            transform: scale(1.12);
            box-shadow: 0 0 0 3px rgba(124,58,237,0.2);
        }

        @keyframes slideIn {
            from { opacity: 0; transform: translateY(30px) scale(0.97); }
            to   { opacity: 1; transform: translateY(0) scale(1); }
        }
        .login-box { animation: slideIn 0.5s ease forwards; }
    </style>
</head>
<body>
<div class="login-page">
    <div class="login-bg"></div>
    <div class="login-bg-overlay"></div>

    <div class="login-box">
        <!-- Logo & titre -->
        <div class="login-logo">
            <div class="login-icon">🚀</div>
            <div class="login-title">Créer un compte</div>
            <div class="login-subtitle">Rejoignez LocationAuto gratuitement</div>
        </div>

        <!-- Avatar picker -->
        <div class="avatar-row">
            <div class="avatar-pick selected" onclick="selectAvatar(this)">🧑</div>
            <div class="avatar-pick" onclick="selectAvatar(this)">👩</div>
            <div class="avatar-pick" onclick="selectAvatar(this)">🧔</div>
            <div class="avatar-pick" onclick="selectAvatar(this)">👨‍💼</div>
            <div class="avatar-pick" onclick="selectAvatar(this)">👩‍💼</div>
        </div>

        <!-- Erreur -->
        <% if(request.getAttribute("erreur") != null){ %>
            <div class="alert alert-danger">⚠️ <%= request.getAttribute("erreur") %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/inscription" method="post">

            <!-- Nom + Prénom côte à côte -->
            <div class="form-row">
                <div class="form-group">
                    <label>Nom</label>
                    <div class="input-icon-wrap">
                        <span>👤</span>
                        <input type="text" name="nom" placeholder="Votre nom" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Prénom</label>
                    <div class="input-icon-wrap">
                        <span>✏️</span>
                        <input type="text" name="prenom" placeholder="Votre prénom" required/>
                    </div>
                </div>
            </div>

            <div class="divider">CONTACT</div>

            <!-- Email -->
            <div class="form-group">
                <label>Adresse Email</label>
                <div class="input-icon-wrap">
                    <span>📧</span>
                    <input type="email" name="email"
                           placeholder="exemple@email.com" required/>
                </div>
            </div>

            <div class="divider">SÉCURITÉ</div>

            <!-- Mot de passe -->
            <div class="form-group">
                <label>Mot de passe</label>
                <div class="input-icon-wrap">
                    <span>🔒</span>
                    <input type="password" name="motDePasse" id="pwd"
                           placeholder="Min. 8 caractères" required
                           oninput="checkStrength(this.value)"/>
                </div>
                <div class="strength-bar">
                    <span id="s1"></span>
                    <span id="s2"></span>
                    <span id="s3"></span>
                    <span id="s4"></span>
                </div>
                <div class="strength-label" id="strength-label">Force du mot de passe</div>
            </div>

            <!-- CGU -->
            <label class="terms">
                <input type="checkbox" required/>
                J'accepte les <a href="#">conditions d'utilisation</a>
                et la <a href="#">politique de confidentialité</a>
            </label>

            <button type="submit" class="btn-login-submit">
                🚀 Créer mon compte
            </button>
        </form>

        <div class="login-link">
            Déjà un compte ?
            <a href="${pageContext.request.contextPath}/login">Se connecter →</a>
        </div>
    </div>
</div>

<script>
function selectAvatar(el) {
    document.querySelectorAll('.avatar-pick').forEach(a => a.classList.remove('selected'));
    el.classList.add('selected');
}

function checkStrength(val) {
    const bars   = [s1, s2, s3, s4];
    const label  = document.getElementById('strength-label');
    const colors = ['#E63946','#FF8C00','#FFD700','#00C882'];
    const labels = ['Très faible','Faible','Moyen','Fort'];

    let score = 0;
    if (val.length >= 8)               score++;
    if (/[A-Z]/.test(val))             score++;
    if (/[0-9]/.test(val))             score++;
    if (/[^A-Za-z0-9]/.test(val))      score++;

    bars.forEach((b, i) => {
        b.style.background = i < score ? colors[score - 1] : 'rgba(255,255,255,0.08)';
    });
    label.style.color = score > 0 ? colors[score - 1] : 'rgba(255,255,255,0.3)';
    label.textContent  = score > 0 ? labels[score - 1] : 'Force du mot de passe';
}
</script>
</body>
</html>
