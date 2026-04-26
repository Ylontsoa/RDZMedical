package com.rdzmedical.dao;

import com.rdzmedical.model.Medecin;
import com.rdzmedical.model.Patient;
import com.rdzmedical.model.User;
import com.rdzmedical.util.DBConnection;

import java.sql.*;
import java.util.UUID;

public class UserDAO {

    // =========================
    // LOGIN
    // =========================
    public User login(String username, String password) throws SQLException {
        String sql = "SELECT * FROM `USER` WHERE (id = ? OR email = ?) AND password = ?";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)
        ) {
            ps.setString(1, username);
            ps.setString(2, username);
            ps.setString(3, password);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapUser(rs);
                }
            }
        }

        return null;
    }

    // =========================
    // REGISTER PATIENT
    // =========================
    public void registerPatient(User user, Patient patient) throws SQLException {
        Connection c = DBConnection.getConnection();

        try {
            c.setAutoCommit(false);

            // insertion USER
            insertUser(c, user);

            // insertion PATIENT
            String sql = "INSERT INTO PATIENT (idpat, id_user, datenais) VALUES (?, ?, ?)";

            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setString(1, patient.getIdpat());
                ps.setString(2, user.getId());
                ps.setDate(3, patient.getDateNais());
                ps.executeUpdate();
            }

            c.commit();

        } catch (SQLException e) {
            c.rollback();
            throw e;

        } finally {
            c.setAutoCommit(true);
            c.close();
        }
    }

    // =========================
    // REGISTER MEDECIN
    // =========================
    public void registerMedecin(User user, Medecin medecin) throws SQLException {
        Connection c = DBConnection.getConnection();

        try {
            c.setAutoCommit(false);

            // insertion USER
            insertUser(c, user);

            // insertion MEDECIN
            String sql = "INSERT INTO MEDECIN (idmed, id_user, specialite, taux_horaire, lieu) VALUES (?, ?, ?, ?, ?)";

            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setString(1, medecin.getIdmed());
                ps.setString(2, user.getId());
                ps.setString(3, medecin.getSpecialite());
                ps.setInt(4, medecin.getTauxHoraire());
                ps.setString(5, medecin.getLieu());
                ps.executeUpdate();
            }

            c.commit();

        } catch (SQLException e) {
            c.rollback();
            throw e;

        } finally {
            c.setAutoCommit(true);
            c.close();
        }
    }

    // =========================
    // IMPORTANT :
    // AJOUT POUR ADMIN ADD MEDECIN
    // =========================
    public String insertMedecinUser(String nom, String email, String password) throws SQLException {

        Connection c = DBConnection.getConnection();

        try {
            // générer automatiquement un ID unique
            String generatedId = "USR" + UUID.randomUUID()
                    .toString()
                    .replace("-", "")
                    .substring(0, 8)
                    .toUpperCase();

            String sql = "INSERT INTO `USER` (id, nom, email, password, role) VALUES (?, ?, ?, ?, ?)";

            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setString(1, generatedId);
                ps.setString(2, nom);
                ps.setString(3, email);
                ps.setString(4, password);
                ps.setString(5, "MEDECIN");

                ps.executeUpdate();
            }

            return generatedId;

        } finally {
            c.close();
        }
    }

    // =========================
    // CHECK EMAIL
    // =========================
    public boolean emailExists(String email) throws SQLException {
        String sql = "SELECT id FROM `USER` WHERE email = ?";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)
        ) {
            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    // =========================
    // CHECK ID
    // =========================
    public boolean idExists(String id) throws SQLException {
        String sql = "SELECT id FROM `USER` WHERE id = ?";

        try (
            Connection c = DBConnection.getConnection();
            PreparedStatement ps = c.prepareStatement(sql)
        ) {
            ps.setString(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    // =========================
    // INSERT USER
    // =========================
    private void insertUser(Connection c, User user) throws SQLException {
        String sql = "INSERT INTO `USER` (id, nom, email, password, role) VALUES (?, ?, ?, ?, ?)";

        try (PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, user.getId());
            ps.setString(2, user.getNom());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getRole());

            ps.executeUpdate();
        }
    }

    // =========================
    // MAP USER
    // =========================
    private User mapUser(ResultSet rs) throws SQLException {
        return new User(
                rs.getString("id"),
                rs.getString("nom"),
                rs.getString("email"),
                rs.getString("password"),
                rs.getString("role")
        );
    }
}