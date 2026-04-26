package com.rdzmedical.model;

public class Medecin {
    private String idmed;
    private String idUser;       // FK → USER.id
    private String nommed;       // dénormalisé depuis USER
    private String email;        // dénormalisé depuis USER
    private String specialite;
    private int    tauxHoraire;
    private String lieu;

    public Medecin() {}

    public Medecin(String idmed, String idUser, String nommed, String email,
                   String specialite, int tauxHoraire, String lieu) {
        this.idmed       = idmed;
        this.idUser      = idUser;
        this.nommed      = nommed;
        this.email       = email;
        this.specialite  = specialite;
        this.tauxHoraire = tauxHoraire;
        this.lieu        = lieu;
    }

    public String getIdmed()               { return idmed; }
    public void   setIdmed(String id)      { this.idmed = id; }

    public String getIdUser()              { return idUser; }
    public void   setIdUser(String id)     { this.idUser = id; }

    public String getNommed()              { return nommed; }
    public void   setNommed(String n)      { this.nommed = n; }

    public String getEmail()               { return email; }
    public void   setEmail(String e)       { this.email = e; }

    public String getSpecialite()          { return specialite; }
    public void   setSpecialite(String s)  { this.specialite = s; }

    public int    getTauxHoraire()         { return tauxHoraire; }
    public void   setTauxHoraire(int t)    { this.tauxHoraire = t; }

    public String getLieu()                { return lieu; }
    public void   setLieu(String l)        { this.lieu = l; }
}