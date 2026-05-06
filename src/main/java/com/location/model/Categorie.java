package com.location.model;

public class Categorie {
    private int idCategorie;
    private String nom;
    private String description;

    public Categorie() {}

    public int getIdCategorie() { return idCategorie; }
    public void setIdCategorie(int id) { this.idCategorie = id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getDescription() { return description; }
    public void setDescription(String desc) { this.description = desc; }
}