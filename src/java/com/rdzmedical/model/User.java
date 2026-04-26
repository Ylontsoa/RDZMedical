package com.rdzmedical.model;

public class User {
    private String id;
    private String nom;
    private String email;
    private String password;
    private String role;

    public User() {}

    public User(String id, String nom, String email, String password, String role) {
        this.id       = id;
        this.nom      = nom;
        this.email    = email;
        this.password = password;
        this.role     = role;
    }

    public String getId()                { return id; }
    public void   setId(String id)       { this.id = id; }
    public String getNom()               { return nom; }
    public void   setNom(String nom)     { this.nom = nom; }
    public String getUsername()          { return nom; }   // alias pour LoginServlet
    public String getEmail()             { return email; }
    public void   setEmail(String email) { this.email = email; }
    public String getPassword()          { return password; }
    public void   setPassword(String p)  { this.password = p; }
    public String getRole()              { return role; }
    public void   setRole(String role)   { this.role = role; }
}