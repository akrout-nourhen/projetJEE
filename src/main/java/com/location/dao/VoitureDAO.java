package com.location.dao;

import com.location.model.Voiture;
import com.location.util.DBConnection;
import java.sql.*;
import java.util.*;

public class VoitureDAO {

    public List<Voiture> getAllVoitures() {
        return filtrer(null, 0, 0, 0, 0, null);
    }

    public List<Voiture> filtrer(String marque, int idCategorie,
                                  double prixMin, double prixMax,
                                  int annee, String couleur) {
        List<Voiture> liste = new ArrayList<>();
        StringBuilder sql = new StringBuilder(
            "SELECT * FROM voiture WHERE Disponibilite=1");
        if (marque != null && !marque.isEmpty())
            sql.append(" AND Marque=?");
        if (idCategorie > 0)
            sql.append(" AND ID_categorie=?");
        if (prixMin > 0)
            sql.append(" AND Prix_par_jour>=?");
        if (prixMax > 0)
            sql.append(" AND Prix_par_jour<=?");
        if (annee > 0)
            sql.append(" AND Annee=?");
        if (couleur != null && !couleur.isEmpty())
            sql.append(" AND Couleur=?");
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            int i = 1;
            if (marque != null && !marque.isEmpty()) ps.setString(i++, marque);
            if (idCategorie > 0) ps.setInt(i++, idCategorie);
            if (prixMin > 0) ps.setDouble(i++, prixMin);
            if (prixMax > 0) ps.setDouble(i++, prixMax);
            if (annee > 0) ps.setInt(i++, annee);
            if (couleur != null && !couleur.isEmpty()) ps.setString(i++, couleur);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                liste.add(mapVoiture(rs));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public Voiture getVoitureById(int id) {
        String sql = "SELECT * FROM voiture WHERE ID_voiture=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapVoiture(rs);
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }

    public boolean addVoiture(Voiture v) {
        String sql = "INSERT INTO voiture (ID_categorie,Marque,Modele," +
                     "Annee,Couleur,Kilometrage,Prix_par_jour,Disponibilite,Image)" +
                     " VALUES(?,?,?,?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, v.getIdCategorie());
            ps.setString(2, v.getMarque());
            ps.setString(3, v.getModele());
            ps.setInt(4, v.getAnnee());
            ps.setString(5, v.getCouleur());
            ps.setInt(6, v.getKilometrage());
            ps.setDouble(7, v.getPrixParJour());
            ps.setBoolean(8, true);
            ps.setString(9, v.getImage());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean updateVoiture(Voiture v) {
        String sql = "UPDATE voiture SET ID_categorie=?,Marque=?,Modele=?," +
                     "Annee=?,Couleur=?,Kilometrage=?,Prix_par_jour=?," +
                     "Disponibilite=?,Image=? WHERE ID_voiture=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, v.getIdCategorie());
            ps.setString(2, v.getMarque());
            ps.setString(3, v.getModele());
            ps.setInt(4, v.getAnnee());
            ps.setString(5, v.getCouleur());
            ps.setInt(6, v.getKilometrage());
            ps.setDouble(7, v.getPrixParJour());
            ps.setBoolean(8, v.isDisponibilite());
            ps.setString(9, v.getImage());
            ps.setInt(10, v.getIdVoiture());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean deleteVoiture(int id) {
        String sql = "DELETE FROM voiture WHERE ID_voiture=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private Voiture mapVoiture(ResultSet rs) throws SQLException {
        Voiture v = new Voiture();
        v.setIdVoiture(rs.getInt("ID_voiture"));
        v.setIdCategorie(rs.getInt("ID_categorie"));
        v.setMarque(rs.getString("Marque"));
        v.setModele(rs.getString("Modele"));
        v.setAnnee(rs.getInt("Annee"));
        v.setCouleur(rs.getString("Couleur"));
        v.setKilometrage(rs.getInt("Kilometrage"));
        v.setPrixParJour(rs.getDouble("Prix_par_jour"));
        v.setDisponibilite(rs.getBoolean("Disponibilite"));
        v.setImage(rs.getString("Image"));
        return v;
    }
}