package com.location.dao;

import com.location.model.reservation;
import com.location.util.DBConnection;
import java.sql.*;
import java.util.*;

public class reservationDAO {

    public boolean addReservation(reservation r) {
        String sql = "INSERT INTO reservation (ID_utilisateur,ID_voiture," +
                     "Date_debut,Date_fin,Statut,Montant_total) VALUES(?,?,?,?,?,?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, r.getIdUtilisateur());
            ps.setInt(2, r.getIdVoiture());
            ps.setDate(3, r.getDateDebut());
            ps.setDate(4, r.getDateFin());
            ps.setString(5, "EN_ATTENTE");
            ps.setDouble(6, r.getMontantTotal());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    public List<reservation> getAllReservations() {
        List<reservation> liste = new ArrayList<>();
        String sql = "SELECT * FROM reservation";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) { liste.add(mapReservation(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public List<reservation> getByUser(int idUser) {
        List<reservation> liste = new ArrayList<>();
        String sql = "SELECT * FROM reservation WHERE ID_utilisateur=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, idUser);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) { liste.add(mapReservation(rs)); }
        } catch (SQLException e) { e.printStackTrace(); }
        return liste;
    }

    public boolean updateStatut(int id, String statut) {
        String sql = "UPDATE reservation SET Statut=? WHERE ID_reservation=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, statut);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) { e.printStackTrace(); return false; }
    }

    private reservation mapReservation(ResultSet rs) throws SQLException {
        reservation r = new reservation();
        r.setIdReservation(rs.getInt("ID_reservation"));
        r.setIdUtilisateur(rs.getInt("ID_utilisateur"));
        r.setIdVoiture(rs.getInt("ID_voiture"));
        r.setDateDebut(rs.getDate("Date_debut"));
        r.setDateFin(rs.getDate("Date_fin"));
        r.setStatut(rs.getString("Statut"));
        r.setMontantTotal(rs.getDouble("Montant_total"));
        return r;
    }
}