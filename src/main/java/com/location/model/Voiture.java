package com.location.model;

public class Voiture {
    private int idVoiture;
    private int idCategorie;
    private String marque;
    private String modele;
    private int annee;
    private String couleur;
    private int kilometrage;
    private double prixParJour;
    private boolean disponibilite;
    private String image;

    public Voiture() {}

    public int getIdVoiture() { return idVoiture; }
    public void setIdVoiture(int id) { this.idVoiture = id; }
    public int getIdCategorie() { return idCategorie; }
    public void setIdCategorie(int id) { this.idCategorie = id; }
    public String getMarque() { return marque; }
    public void setMarque(String marque) { this.marque = marque; }
    public String getModele() { return modele; }
    public void setModele(String modele) { this.modele = modele; }
    public int getAnnee() { return annee; }
    public void setAnnee(int annee) { this.annee = annee; }
    public String getCouleur() { return couleur; }
    public void setCouleur(String couleur) { this.couleur = couleur; }
    public int getKilometrage() { return kilometrage; }
    public void setKilometrage(int km) { this.kilometrage = km; }
    public double getPrixParJour() { return prixParJour; }
    public void setPrixParJour(double prix) { this.prixParJour = prix; }
    public boolean isDisponibilite() { return disponibilite; }
    public void setDisponibilite(boolean dispo) { this.disponibilite = dispo; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
}