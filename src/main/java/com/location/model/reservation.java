package com.location.model;

import java.sql.Date;

public class reservation {
    private int idReservation;
    private int idUtilisateur;
    private int idVoiture;
    private Date dateDebut;
    private Date dateFin;
    private String statut;
    private double montantTotal;

    public reservation() {}

    public int getIdReservation() { return idReservation; }
    public void setIdReservation(int id) { this.idReservation = id; }
    public int getIdUtilisateur() { return idUtilisateur; }
    public void setIdUtilisateur(int id) { this.idUtilisateur = id; }
    public int getIdVoiture() { return idVoiture; }
    public void setIdVoiture(int id) { this.idVoiture = id; }
    public Date getDateDebut() { return dateDebut; }
    public void setDateDebut(Date date) { this.dateDebut = date; }
    public Date getDateFin() { return dateFin; }
    public void setDateFin(Date date) { this.dateFin = date; }
    public String getStatut() { return statut; }
    public void setStatut(String statut) { this.statut = statut; }
    public double getMontantTotal() { return montantTotal; }
    public void setMontantTotal(double montant) { this.montantTotal = montant; }
}