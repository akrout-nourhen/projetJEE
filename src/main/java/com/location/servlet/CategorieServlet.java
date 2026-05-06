package com.location.servlet;

import com.location.dao.CategorieDAO;
import com.location.model.Categorie;
import com.location.model.utilisateur;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.*;
import java.util.*;

@WebServlet("/categorie")
public class CategorieServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";
        CategorieDAO dao = new CategorieDAO();
        switch (action) {
            case "list":
                req.setAttribute("listeCategories", dao.getAllCategories());
                req.getRequestDispatcher("/jsp/agent/listeCategorie.jsp")
                   .forward(req, res);
                break;
            case "delete":
                dao.deleteCategorie(Integer.parseInt(req.getParameter("id")));
                res.sendRedirect(req.getContextPath() + "/categorie?action=list");
                break;
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Categorie c = new Categorie();
        c.setNom(req.getParameter("nom"));
        c.setDescription(req.getParameter("description"));
        new CategorieDAO().addCategorie(c);
        res.sendRedirect(req.getContextPath() + "/categorie?action=list");
    }
}