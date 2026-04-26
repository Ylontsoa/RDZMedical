package com.rdzmedical.model;

import java.sql.Timestamp;

public class RendezVous {
    private String    idrdv;
    private String    idmed;
    private String    idpat;
    private Timestamp dateRdv;
    private String    statut;   // CONFIRME | EN_ATTENTE | ANNULE
    // Champs dénormalisés pour l'affichage (JOIN côté DAO)
    private String    nomMedecin;
    private String    specialite;
    private String    nomPatient;

    public RendezVous() {}

    public RendezVous(String idrdv, String idmed, String idpat,
                      Timestamp dateRdv, String statut) {
        this.idrdv  = idrdv;
        this.idmed  = idmed;
        this.idpat  = idpat;
        this.dateRdv= dateRdv;
        this.statut = statut;
    }

    public String    getIdrdv()                  { return idrdv; }
    public void      setIdrdv(String id)         { this.idrdv = id; }

    public String    getIdmed()                  { return idmed; }
    public void      setIdmed(String id)         { this.idmed = id; }

    public String    getIdpat()                  { return idpat; }
    public void      setIdpat(String id)         { this.idpat = id; }

    public Timestamp getDateRdv()                { return dateRdv; }
    public void      setDateRdv(Timestamp d)     { this.dateRdv = d; }

    public String    getStatut()                 { return statut; }
    public void      setStatut(String s)         { this.statut = s; }

    public String    getNomMedecin()             { return nomMedecin; }
    public void      setNomMedecin(String n)     { this.nomMedecin = n; }

    public String    getSpecialite()             { return specialite; }
    public void      setSpecialite(String s)     { this.specialite = s; }

    public String    getNomPatient()             { return nomPatient; }
    public void      setNomPatient(String n)     { this.nomPatient = n; }
}