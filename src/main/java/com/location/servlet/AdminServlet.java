package com.location.servlet;

import com.location.dao.utilisateurDAO;
import com.location.model.utilisateur;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;

@WebServlet("/admin/*")
public class AdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        utilisateur admin = (utilisateur) req.getSession().getAttribute("utilisateur");
        if(admin == null || !admin.getTypeUser().equals("ADMIN")){
            res.sendRedirect(req.getContextPath() + "/jsp/accesRefuse.jsp");
            return;
        }
        String path = req.getPathInfo();
        if("/addAgent".equals(path)){
            utilisateur agent = new utilisateur();
            agent.setNom(req.getParameter("nom"));
            agent.setPrenom(req.getParameter("prenom"));
            agent.setEmail(req.getParameter("email"));
            agent.setMotDePasse(req.getParameter("motDePasse"));
            agent.setTypeUser("AGENT");
            boolean ok = new utilisateurDAO().addUtilisateur(agent);
            if(!ok){
                req.setAttribute("erreur", "Email déjà utilisé!");
                req.getRequestDispatcher("/jsp/admin/dashboard.jsp").forward(req, res);
                return;
            }
        }
        res.sendRedirect(req.getContextPath() + "/jsp/admin/dashboard.jsp?success=1");
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        utilisateur admin = (utilisateur) req.getSession().getAttribute("utilisateur");
        if(admin == null || !admin.getTypeUser().equals("ADMIN")){
            res.sendRedirect(req.getContextPath() + "/jsp/accesRefuse.jsp");
            return;
        }
        String path = req.getPathInfo();
        if("/deleteAgent".equals(path)){
            int id = Integer.parseInt(req.getParameter("id"));
            new utilisateurDAO().deleteUtilisateur(id);
        }
        res.sendRedirect(req.getContextPath() + "/jsp/admin/dashboard.jsp");
    }
}