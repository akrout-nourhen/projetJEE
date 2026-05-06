package com.location.servlet;
 
import com.location.dao.utilisateurDAO;
import com.location.model.utilisateur;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
 
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
 
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
 
        // ✅ Afficher message succès après inscription
        String success = req.getParameter("success");
        if ("1".equals(success)) {
            req.setAttribute("succes", "Inscription réussie ! Connectez-vous maintenant.");
        }
 
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
    }
 
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
 
        String email = req.getParameter("email");
        String mdp   = req.getParameter("motDePasse");
 
        // ✅ Validation des champs vides
        if (email == null || email.trim().isEmpty() ||
            mdp == null || mdp.trim().isEmpty()) {
            req.setAttribute("erreur", "Email et mot de passe sont obligatoires !");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
            return;
        }
 
        utilisateur user = new utilisateurDAO().authenticate(email.trim(), mdp.trim());
 
        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("utilisateur", user);
            session.setAttribute("typeUser", user.getTypeUser());
 
            // ✅ Redirection selon le type d'utilisateur
            switch (user.getTypeUser()) {
                case "ADMIN":
                    res.sendRedirect(req.getContextPath() + "/jsp/admin/dashboard.jsp");
                    break;
                case "AGENT":
                    res.sendRedirect(req.getContextPath() + "/jsp/agent/dashboard.jsp");
                    break;
                default:
                    res.sendRedirect(req.getContextPath() + "/jsp/utilisateur/accueil.jsp");
            }
        } else {
            req.setAttribute("erreur", "Email ou mot de passe incorrect !");
            req.getRequestDispatcher("/jsp/login.jsp").forward(req, res);
        }
    }
}