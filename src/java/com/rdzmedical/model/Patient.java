package com.rdzmedical.model;

import java.sql.Date;

public class Patient {
    private String idpat;
    private String idUser;    // FK → USER.id
    private String nomPat;    // dénormalisé depuis USER pour confort d'affichage
    private String email;     // dénormalisé depuis USER
    private Date   dateNais;

    public Patient() {}

    public Patient(String idpat, String idUser, String nomPat, String email, Date dateNais) {
        this.idpat   = idpat;
        this.idUser  = idUser;
        this.nomPat  = nomPat;
        this.email   = email;
        this.dateNais= dateNais;
    }

    public String getIdpat()               { return idpat; }
    public void   setIdpat(String idpat)   { this.idpat = idpat; }

    public String getIdUser()              { return idUser; }
    public void   setIdUser(String id)     { this.idUser = id; }

    public String getNomPat()              { return nomPat; }
    public void   setNomPat(String n)      { this.nomPat = n; }

    public String getEmail()               { return email; }
    public void   setEmail(String email)   { this.email = email; }

    public Date   getDateNais()            { return dateNais; }
    public void   setDateNais(Date d)      { this.dateNais = d; }
}