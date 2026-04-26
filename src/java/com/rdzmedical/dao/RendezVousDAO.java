package com.rdzmedical.dao;

import com.rdzmedical.model.RendezVous;
import com.rdzmedical.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RendezVousDAO {

    // CREATE
    public void create(RendezVous rdv) throws SQLException {
        String sql = "INSERT INTO RDV (idrdv, idmed, idpat, date_rdv, statut) VALUES (?, ?, ?, ?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString   (1, rdv.getIdrdv());
            ps.setString   (2, rdv.getIdmed());
            ps.setString   (3, rdv.getIdpat());
            ps.setTimestamp(4, rdv.getDateRdv());
            ps.setString   (5, rdv.getStatut() != null ? rdv.getStatut() : "EN_ATTENTE");
            ps.executeUpdate();
        }
    }

    // READ ALL
    public List<RendezVous> findAll() throws SQLException {
        String sql =
            "SELECT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "ORDER BY r.date_rdv DESC";
        return executeQuery(sql);
    }

    // READ BY PATIENT (via idpat direct)
    public List<RendezVous> findByPatient(String idpat) throws SQLException {
        String sql =
            "SELECT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "WHERE r.idpat = ? " +
            "ORDER BY r.date_rdv DESC";
        return executeQueryWithParam(sql, idpat);
    }

    // UPCOMING BY PATIENT (via id_user) — pour mesRdv et annulationPatient
    public List<RendezVous> getUpcomingRdvByPatient(String idUser) throws SQLException {
        String sql =
            "SELECT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "WHERE p.id_user = ? " +
            "ORDER BY r.date_rdv ASC";
        return executeQueryWithParam(sql, idUser);
    }

    // UPCOMING BY MEDECIN (via id_user)
    public List<RendezVous> getUpcomingRdvByMedecin(String idUser) throws SQLException {
        String sql =
            "SELECT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "WHERE m.id_user = ? " +
            "ORDER BY r.date_rdv ASC";
        return executeQueryWithParam(sql, idUser);
    }

    // FIND BY ID
    public RendezVous findById(String idrdv) throws SQLException {
        String sql =
            "SELECT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "WHERE r.idrdv = ?";
        List<RendezVous> list = executeQueryWithParam(sql, idrdv);
        return list.isEmpty() ? null : list.get(0);
    }

    // PATIENTS CONSULTÉS PAR UN MÉDECIN
    public List<RendezVous> getPatientsByMedecin(String idUser) throws SQLException {
        String sql =
            "SELECT DISTINCT r.idrdv, r.idmed, r.idpat, r.date_rdv, r.statut, " +
            "       mu.nom AS nom_medecin, m.specialite, pu.nom AS nom_patient " +
            "FROM RDV r " +
            "JOIN MEDECIN m  ON r.idmed = m.idmed   JOIN `USER` mu ON m.id_user = mu.id " +
            "JOIN PATIENT p  ON r.idpat = p.idpat   JOIN `USER` pu ON p.id_user = pu.id " +
            "WHERE m.id_user = ? AND r.statut != 'ANNULE' " +
            "ORDER BY pu.nom ASC";
        return executeQueryWithParam(sql, idUser);
    }

    // ── ALIAS pour compatibilité avec les anciens appels ────────────────────

    // Alias de getUpcomingRdvByPatient — appelé si tu passes idpat direct
    public List<RendezVous> getRdvByPatient(String idUser) throws SQLException {
        return getUpcomingRdvByPatient(idUser);
    }

    // Alias supprimerRdv → appelle annuler (statut ANNULE)
    // Si tu veux une vraie suppression DELETE, utilise deleteRdv()
    public void supprimerRdv(String idrdv) throws SQLException {
        annuler(idrdv);
    }

    // Surcharge int pour compatibilité si appelé avec un int
    public void supprimerRdv(int idrdv) throws SQLException {
        annuler(String.valueOf(idrdv));
    }

    // DELETE physique (si besoin)
    public boolean deleteRdv(String idrdv) throws SQLException {
        String sql = "DELETE FROM RDV WHERE idrdv = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, idrdv);
            return ps.executeUpdate() > 0;
        }
    }

    // ── COUNTS ──────────────────────────────────────────────────────────────

    public int countByPatient(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(*) FROM RDV r " +
            "JOIN PATIENT p ON r.idpat = p.idpat " +
            "WHERE p.id_user = ?", idUser);
    }

    public int countUpcomingByPatient(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(*) FROM RDV r " +
            "JOIN PATIENT p ON r.idpat = p.idpat " +
            "WHERE p.id_user = ? AND r.date_rdv >= NOW() AND r.statut != 'ANNULE'", idUser);
    }

    public int countDistinctMedecinsByPatient(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(DISTINCT r.idmed) FROM RDV r " +
            "JOIN PATIENT p ON r.idpat = p.idpat " +
            "WHERE p.id_user = ?", idUser);
    }

    public int countByMedecin(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(*) FROM RDV r " +
            "JOIN MEDECIN m ON r.idmed = m.idmed " +
            "WHERE m.id_user = ?", idUser);
    }

    public int countUpcomingByMedecin(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(*) FROM RDV r " +
            "JOIN MEDECIN m ON r.idmed = m.idmed " +
            "WHERE m.id_user = ? AND r.date_rdv >= NOW() AND r.statut != 'ANNULE'", idUser);
    }

    public int countDistinctPatientsByMedecin(String idUser) throws SQLException {
        return count(
            "SELECT COUNT(DISTINCT r.idpat) FROM RDV r " +
            "JOIN MEDECIN m ON r.idmed = m.idmed " +
            "WHERE m.id_user = ?", idUser);
    }

    public int countAll() throws SQLException {
        return count("SELECT COUNT(*) FROM RDV", null);
    }

    public int countToday() throws SQLException {
        return count(
            "SELECT COUNT(*) FROM RDV " +
            "WHERE DATE(date_rdv) = CURDATE() AND statut != 'ANNULE'", null);
    }

    // ── ACTIONS ─────────────────────────────────────────────────────────────

    public boolean annuler(String idrdv) throws SQLException {
        return updateStatut(idrdv, "ANNULE");
    }

    public boolean confirmer(String idrdv) throws SQLException {
        return updateStatut(idrdv, "CONFIRME");
    }

    private boolean updateStatut(String idrdv, String statut) throws SQLException {
        String sql = "UPDATE RDV SET statut = ? WHERE idrdv = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, statut);
            ps.setString(2, idrdv);
            return ps.executeUpdate() > 0;
        }
    }

    // ── CRÉNEAUX PRIS ────────────────────────────────────────────────────────

    public List<Timestamp> getCreneauxPris(String idmed, Date date) throws SQLException {
        List<Timestamp> result = new ArrayList<>();
        String sql = "SELECT date_rdv FROM RDV " +
                     "WHERE idmed = ? AND DATE(date_rdv) = ? AND statut != 'ANNULE'";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, idmed);
            ps.setDate  (2, date);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) result.add(rs.getTimestamp("date_rdv"));
            }
        }
        return result;
    }

    // ── TOP 5 MÉDECINS ───────────────────────────────────────────────────────

    public List<Object[]> getTop5Medecins() throws SQLException {
        List<Object[]> result = new ArrayList<>();
        String sql =
            "SELECT m.idmed, u.nom, m.specialite, COUNT(r.idrdv) AS nb " +
            "FROM MEDECIN m " +
            "JOIN `USER` u ON m.id_user = u.id " +
            "LEFT JOIN RDV r ON m.idmed = r.idmed AND r.statut != 'ANNULE' " +
            "GROUP BY m.idmed, u.nom, m.specialite " +
            "ORDER BY nb DESC LIMIT 5";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next())
                result.add(new Object[]{
                    rs.getString("idmed"),
                    rs.getString("nom"),
                    rs.getString("specialite"),
                    rs.getInt   ("nb")
                });
        }
        return result;
    }

    // ── HELPERS PRIVÉS ───────────────────────────────────────────────────────

    private List<RendezVous> executeQuery(String sql) throws SQLException {
        List<RendezVous> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) list.add(map(rs));
        }
        return list;
    }

    private List<RendezVous> executeQueryWithParam(String sql, String param) throws SQLException {
        List<RendezVous> list = new ArrayList<>();
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, param);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) list.add(map(rs));
            }
        }
        return list;
    }

    private int count(String sql, String param) throws SQLException {
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            if (param != null) ps.setString(1, param);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    
    
    private RendezVous map(ResultSet rs) throws SQLException {
        RendezVous r = new RendezVous(
            rs.getString  ("idrdv"),
            rs.getString  ("idmed"),
            rs.getString  ("idpat"),
            rs.getTimestamp("date_rdv"),
            rs.getString  ("statut")
        );
        try { r.setNomMedecin(rs.getString("nom_medecin")); } catch (SQLException ignored) {}
        try { r.setSpecialite(rs.getString("specialite"));  } catch (SQLException ignored) {}
        try { r.setNomPatient(rs.getString("nom_patient")); } catch (SQLException ignored) {}
        return r;
    }
}