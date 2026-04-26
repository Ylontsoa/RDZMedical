package com.rdzmedical.dao;

import com.rdzmedical.model.Patient;
import com.rdzmedical.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PatientDAO {

    // READ ALL
    public List<Patient> getAllPatients() {
        List<Patient> liste = new ArrayList<>();
        String sql = "SELECT p.idpat, p.id_user, p.datenais, u.nom AS nomPat, u.email " +
                     "FROM PATIENT p JOIN `USER` u ON p.id_user = u.id " +
                     "ORDER BY p.idpat ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(map(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return liste;
    }

    // FIND BY idpat
    public Patient getPatientById(String idpat) {
        String sql = "SELECT p.idpat, p.id_user, p.datenais, u.nom AS nomPat, u.email " +
                     "FROM PATIENT p JOIN `USER` u ON p.id_user = u.id " +
                     "WHERE p.idpat = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idpat);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // FIND BY id_user
    public Patient getPatientByUserId(String idUser) {
        String sql = "SELECT p.idpat, p.id_user, p.datenais, u.nom AS nomPat, u.email " +
                     "FROM PATIENT p JOIN `USER` u ON p.id_user = u.id " +
                     "WHERE p.id_user = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idUser);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // PATIENTS CONSULTÉS PAR UN MÉDECIN (via id_user du médecin connecté)
    public List<Patient> getPatientsByMedecin(String idUser) {
        List<Patient> liste = new ArrayList<>();
        String sql = "SELECT DISTINCT p.idpat, p.id_user, p.datenais, " +
                     "       pu.nom AS nomPat, pu.email " +
                     "FROM RDV r " +
                     "JOIN MEDECIN m  ON r.idmed  = m.idmed " +
                     "JOIN PATIENT p  ON r.idpat  = p.idpat " +
                     "JOIN `USER`  pu ON p.id_user = pu.id " +
                     "WHERE m.id_user = ? AND r.statut != 'ANNULE' " +
                     "ORDER BY pu.nom ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idUser);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(map(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return liste;
    }

    // CREATE
    public void insertPatient(Patient p) {
        String sql = "INSERT INTO PATIENT (idpat, id_user, datenais) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, p.getIdpat());
            ps.setString(2, p.getIdUser());
            ps.setDate  (3, p.getDateNais());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // UPDATE
    public void updatePatient(Patient p) {
        String sql = "UPDATE PATIENT SET datenais = ? WHERE idpat = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDate  (1, p.getDateNais());
            ps.setString(2, p.getIdpat());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // DELETE
    public void deletePatient(String idpat) {
        String sql = "DELETE FROM PATIENT WHERE idpat = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idpat);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // COUNT
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM PATIENT";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // MAPPER
    private Patient map(ResultSet rs) throws SQLException {
        Patient p = new Patient();
        p.setIdpat   (rs.getString("idpat"));
        p.setIdUser  (rs.getString("id_user"));
        p.setNomPat  (rs.getString("nomPat"));
        p.setEmail   (rs.getString("email"));
        p.setDateNais(rs.getDate  ("datenais"));
        return p;
    }
}