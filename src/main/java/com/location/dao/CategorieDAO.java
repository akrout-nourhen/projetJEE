package com.location.dao;

import com.location.model.Categorie;
import com.location.util.DBConnection;
import java.sql.*;
import java.util.*;

public class CategorieDAO {

    public List<Categorie> getAllCategories() {
        List<Categorie> liste = new ArrayList<>();
        String sql = "SELECT * FROM categorie";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Categorie c = new Categorie();
                c.setIdCategorie(rs.getInt("ID_categorie"));
                c.setNom(rs.getString("Nom"));
                c.setDescription(rs.getString("Description"));
                liste.add(c);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public boolean addCategorie(Categorie c) {
        String sql = "INSERT INTO categorie (Nom,Description) VALUES(?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, c.getNom());
            ps.setString(2, c.getDescription());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public boolean deleteCategorie(int id) {
        String sql = "DELETE FROM categorie WHERE ID_categorie=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }
}