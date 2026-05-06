package com.location.servlet;
 
import com.location.dao.*;
import com.location.model.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.*;
import java.sql.Date;
 
@WebServlet("/reservation")
public class reservationServlet extends HttpServlet {
 
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
 
        HttpSession session = req.getSession();
        utilisateur user = (utilisateur) session.getAttribute("utilisateur");
 
        
        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
 
        String action = req.getParameter("action");
        if (action == null) action = "list";
 
        reservationDAO dao = new reservationDAO();
 
        switch (action) {
 
            case "list":
                List<reservation> liste;
                if ("UTILISATEUR".equals(user.getTypeUser())) {
                    liste = dao.getByUser(user.getIdUtilisateur());
                } else {
                    liste = dao.getAllReservations();
                }
                req.setAttribute("listeReservations", liste);
                
                req.getRequestDispatcher("/jsp/utilisateur/listeReservation.jsp")
                   .forward(req, res);
                break;
 
            case "form":
                int idV = Integer.parseInt(req.getParameter("idVoiture"));
                req.setAttribute("voiture", new VoitureDAO().getVoitureById(idV));
                req.getRequestDispatcher("/jsp/utilisateur/formReservation.jsp")
                   .forward(req, res);
                break;
 
            case "annuler":
                dao.updateStatut(Integer.parseInt(req.getParameter("id")), "ANNULEE");
                res.sendRedirect(req.getContextPath() + "/reservation?action=list");
                break;
 
            case "confirmer":
                dao.updateStatut(Integer.parseInt(req.getParameter("id")), "CONFIRMEE");
                res.sendRedirect(req.getContextPath() + "/reservation?action=list");
                break;
 
            default:
                res.sendRedirect(req.getContextPath() + "/reservation?action=list");
                break;
        }
    }
 
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
 
        HttpSession session = req.getSession();
        utilisateur user = (utilisateur) session.getAttribute("utilisateur");
 
        
        if (user == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
 
        try {
            reservation r = new reservation();
            r.setIdUtilisateur(user.getIdUtilisateur());
            r.setIdVoiture(Integer.parseInt(req.getParameter("idVoiture")));
            r.setDateDebut(Date.valueOf(req.getParameter("dateDebut")));
            r.setDateFin(Date.valueOf(req.getParameter("dateFin")));
            r.setStatut("EN_ATTENTE");
 
            
            if (!r.getDateFin().after(r.getDateDebut())) {
                req.setAttribute("erreur", "La date de fin doit être après la date de début !");
                int idVoiture = r.getIdVoiture();
                req.setAttribute("voiture", new VoitureDAO().getVoitureById(idVoiture));
                req.getRequestDispatcher("/jsp/utilisateur/formReservation.jsp")
                   .forward(req, res);
                return;
            }
 
            
            Voiture v = new VoitureDAO().getVoitureById(r.getIdVoiture());
            long diff  = r.getDateFin().getTime() - r.getDateDebut().getTime();
            long jours = diff / (1000 * 60 * 60 * 24);
            r.setMontantTotal(jours * v.getPrixParJour());
 
            new reservationDAO().addReservation(r);
            res.sendRedirect(req.getContextPath() + "/reservation?action=list");
 
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("erreur", "Erreur lors de la réservation. Veuillez réessayer.");
            req.getRequestDispatcher("/jsp/utilisateur/formReservation.jsp")
               .forward(req, res);
        }
    }
}
 