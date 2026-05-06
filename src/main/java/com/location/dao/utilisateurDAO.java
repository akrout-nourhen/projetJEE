package com.location.dao;
 
import com.location.model.utilisateur;
import com.location.util.DBConnection;
import java.sql.*;
import java.util.*;
 
public class utilisateurDAO {
 
    public utilisateur authenticate(String email, String mdp) {
        utilisateur user = null;
        // ✅ Comparaison insensible à la casse pour l'email
        String sql = "SELECT * FROM utilisateur WHERE LOWER(Email)=LOWER(?) AND MotDePasse=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email.trim());
            ps.setString(2, mdp.trim());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new utilisateur();
                user.setIdUtilisateur(rs.getInt("ID_utilisateur"));
                user.setNom(rs.getString("Nom"));
                user.setPrenom(rs.getString("Prenom"));
                user.setEmail(rs.getString("Email"));
                user.setMotDePasse(rs.getString("MotDePasse"));
                user.setTypeUser(rs.getString("TypeUser"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }
 
    public boolean addUtilisateur(utilisateur u) {
        // ✅ Vérifier si l'email existe déjà avant d'insérer
        if (emailExiste(u.getEmail())) {
            System.out.println("❌ Email déjà utilisé : " + u.getEmail());
            return false;
        }
 
        String sql = "INSERT INTO utilisateur (Nom, Prenom, Email, MotDePasse, TypeUser) VALUES(?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, u.getNom().trim());
            ps.setString(2, u.getPrenom().trim());
            ps.setString(3, u.getEmail().trim().toLowerCase());
            ps.setString(4, u.getMotDePasse());
            ps.setString(5, "UTILISATEUR");
            return ps.executeUpdate() > 0;
        } catch (SQLIntegrityConstraintViolationException e) {
            System.out.println("❌ Email déjà existant (contrainte SQL) : " + u.getEmail());
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
 
    // ✅ Méthode pour vérifier si un email existe déjà
    public boolean emailExiste(String email) {
        String sql = "SELECT COUNT(*) FROM utilisateur WHERE LOWER(Email) = LOWER(?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email.trim());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
 
    public List<utilisateur> getAllUtilisateurs() {
        List<utilisateur> liste = new ArrayList<>();
        // ✅ Récupérer tous les utilisateurs de type AGENT
        String sql = "SELECT * FROM utilisateur WHERE TypeUser='AGENT'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                utilisateur u = new utilisateur();
                u.setIdUtilisateur(rs.getInt("ID_utilisateur"));
                u.setNom(rs.getString("Nom"));
                u.setPrenom(rs.getString("Prenom"));
                u.setEmail(rs.getString("Email"));
                u.setTypeUser(rs.getString("TypeUser"));
                liste.add(u);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return liste;
    }
 
    public boolean deleteUtilisateur(int id) {
        String sql = "DELETE FROM utilisateur WHERE ID_utilisateur=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}