package com.location.servlet;

import com.location.dao.VoitureDAO;
import com.location.dao.CategorieDAO;
import com.location.model.Voiture;
import com.location.model.utilisateur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/voiture")
public class VoitureServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "catalogue";

        VoitureDAO dao = new VoitureDAO();
        CategorieDAO catDao = new CategorieDAO();

        switch (action) {

            case "list":
                req.setAttribute("listeVoitures", dao.getAllVoitures());
                req.setAttribute("listeCategories", catDao.getAllCategories());
                req.getRequestDispatcher("/jsp/agent/listeVoiture.jsp")
                   .forward(req, res);
                break;

            case "edit":
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("voiture", dao.getVoitureById(id));
                req.setAttribute("listeCategories", catDao.getAllCategories());
                req.getRequestDispatcher("/jsp/agent/modifierVoiture.jsp")
                   .forward(req, res);
                break;

            case "delete":
                dao.deleteVoiture(
                    Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(
                    req.getContextPath() + "/voiture?action=list");
                break;

            case "form":
                req.setAttribute("listeCategories", 
                    catDao.getAllCategories());
                req.getRequestDispatcher("/jsp/agent/ajouterVoiture.jsp")
                   .forward(req, res);
                break;

            case "catalogue":
            default:
                String marque = req.getParameter("marque");
                String couleur = req.getParameter("couleur");
                int idCat = 0;
                double prixMin = 0, prixMax = 0;
                int annee = 0;
                try {
                    if (req.getParameter("idCategorie") != null &&
                        !req.getParameter("idCategorie").isEmpty())
                        idCat = Integer.parseInt(req.getParameter("idCategorie"));
                    if (req.getParameter("prixMin") != null &&
                        !req.getParameter("prixMin").isEmpty())
                        prixMin = Double.parseDouble(req.getParameter("prixMin"));
                    if (req.getParameter("prixMax") != null &&
                        !req.getParameter("prixMax").isEmpty())
                        prixMax = Double.parseDouble(req.getParameter("prixMax"));
                    if (req.getParameter("annee") != null &&
                        !req.getParameter("annee").isEmpty())
                        annee = Integer.parseInt(req.getParameter("annee"));
                } catch (NumberFormatException e) {}

                req.setAttribute("listeVoitures",
                    dao.filtrer(marque, idCat, prixMin, prixMax, annee, couleur));
                req.setAttribute("listeCategories", catDao.getAllCategories());
                req.getRequestDispatcher("/jsp/utilisateur/catalogue.jsp")
                   .forward(req, res);
                break;
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        
        utilisateur user = (utilisateur) session.getAttribute("utilisateur");

        if (user == null || !user.getTypeUser().equals("AGENT")) {
            res.sendRedirect(
                req.getContextPath() + "/jsp/accesRefuse.jsp");
            return;
        }

        String action = req.getParameter("action");
        VoitureDAO dao = new VoitureDAO();

        if ("add".equals(action)) {
            Voiture v = new Voiture();
            v.setIdCategorie(
                Integer.parseInt(req.getParameter("idCategorie")));
            v.setMarque(req.getParameter("marque"));
            v.setModele(req.getParameter("modele"));
            v.setAnnee(
                Integer.parseInt(req.getParameter("annee")));
            v.setCouleur(req.getParameter("couleur"));
            v.setKilometrage(
                Integer.parseInt(req.getParameter("kilometrage")));
            v.setPrixParJour(
                Double.parseDouble(req.getParameter("prixParJour")));
            v.setImage(req.getParameter("image"));
            v.setDisponibilite(true);
            dao.addVoiture(v);

        } else if ("update".equals(action)) {
            Voiture v = new Voiture();
            v.setIdVoiture(
                Integer.parseInt(req.getParameter("idVoiture")));
            v.setIdCategorie(
                Integer.parseInt(req.getParameter("idCategorie")));
            v.setMarque(req.getParameter("marque"));
            v.setModele(req.getParameter("modele"));
            v.setAnnee(
                Integer.parseInt(req.getParameter("annee")));
            v.setCouleur(req.getParameter("couleur"));
            v.setKilometrage(
                Integer.parseInt(req.getParameter("kilometrage")));
            v.setPrixParJour(
                Double.parseDouble(req.getParameter("prixParJour")));
            v.setDisponibilite(
                req.getParameter("disponibilite") != null);
            v.setImage(req.getParameter("image"));
            dao.updateVoiture(v);
        }

        res.sendRedirect(
            req.getContextPath() + "/voiture?action=list");
    }
}