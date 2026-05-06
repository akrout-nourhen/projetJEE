package com.location.servlet;
 
import com.location.dao.utilisateurDAO;
import com.location.model.utilisateur;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
 
@WebServlet("/inscription")
public class inscriptionServlet extends HttpServlet {
 
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/inscription.jsp").forward(req, res);
    }
 
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
 
        String nom      = req.getParameter("nom");
        String prenom   = req.getParameter("prenom");
        String email    = req.getParameter("email");
        String mdp      = req.getParameter("motDePasse");
 
        // ✅ Validation des champs vides
        if (nom == null || nom.trim().isEmpty() ||
            prenom == null || prenom.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            mdp == null || mdp.trim().isEmpty()) {
 
            req.setAttribute("erreur", "Tous les champs sont obligatoires !");
            req.getRequestDispatcher("/jsp/inscription.jsp").forward(req, res);
            return;
        }
 
        utilisateurDAO dao = new utilisateurDAO();
 
        // ✅ Vérifier si l'email est déjà utilisé
        if (dao.emailExiste(email)) {
            req.setAttribute("erreur", "Cet email est déjà utilisé. Veuillez vous connecter ou utiliser un autre email.");
            req.getRequestDispatcher("/jsp/inscription.jsp").forward(req, res);
            return;
        }
 
        // ✅ Créer l'utilisateur
        utilisateur u = new utilisateur();
        u.setNom(nom.trim());
        u.setPrenom(prenom.trim());
        u.setEmail(email.trim().toLowerCase());
        u.setMotDePasse(mdp);
        u.setTypeUser("UTILISATEUR");
 
        boolean ok = dao.addUtilisateur(u);
 
        if (ok) {
            // ✅ Inscription réussie → redirection vers login avec message succès
            res.sendRedirect(req.getContextPath() + "/login?success=1");
        } else {
            req.setAttribute("erreur", "Erreur lors de l'inscription. Veuillez réessayer.");
            req.getRequestDispatcher("/jsp/inscription.jsp").forward(req, res);
        }
    }
}