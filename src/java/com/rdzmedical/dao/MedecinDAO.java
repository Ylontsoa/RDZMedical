package com.rdzmedical.dao;

import com.rdzmedical.model.Medecin;
import com.rdzmedical.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MedecinDAO {

    // READ ALL
    public List<Medecin> getAllMedecins() {
        List<Medecin> liste = new ArrayList<>();
        String sql = "SELECT m.idmed, m.id_user, m.specialite, m.taux_horaire, m.lieu, " +
                     "u.nom AS nommed, u.email " +
                     "FROM MEDECIN m JOIN `USER` u ON m.id_user = u.id " +
                     "ORDER BY m.idmed ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) liste.add(map(rs));
        } catch (Exception e) { e.printStackTrace(); }
        return liste;
    }

    // FIND BY idmed
    public Medecin getMedecinById(String idmed) {
        String sql = "SELECT m.idmed, m.id_user, m.specialite, m.taux_horaire, m.lieu, " +
                     "u.nom AS nommed, u.email " +
                     "FROM MEDECIN m JOIN `USER` u ON m.id_user = u.id " +
                     "WHERE m.idmed = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idmed);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // FIND BY id_user
    public Medecin getMedecinByUserId(String idUser) {
        String sql = "SELECT m.idmed, m.id_user, m.specialite, m.taux_horaire, m.lieu, " +
                     "u.nom AS nommed, u.email " +
                     "FROM MEDECIN m JOIN `USER` u ON m.id_user = u.id " +
                     "WHERE m.id_user = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idUser);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return map(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    // RECHERCHE par nom / spécialité / lieu
    public List<Medecin> rechercher(String query) {
        List<Medecin> liste = new ArrayList<>();
        String sql = "SELECT m.idmed, m.id_user, m.specialite, m.taux_horaire, m.lieu, " +
                     "u.nom AS nommed, u.email " +
                     "FROM MEDECIN m JOIN `USER` u ON m.id_user = u.id " +
                     "WHERE u.nom LIKE ? OR m.specialite LIKE ? OR m.lieu LIKE ? " +
                     "ORDER BY u.nom ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String like = "%" + query + "%";
            ps.setString(1, like);
            ps.setString(2, like);
            ps.setString(3, like);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) liste.add(map(rs));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return liste;
    }

    // INSERT
    public void insertMedecin(Medecin m) {
        String sql = "INSERT INTO MEDECIN (idmed, id_user, specialite, taux_horaire, lieu) " +
                     "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getIdmed());
            ps.setString(2, m.getIdUser());
            ps.setString(3, m.getSpecialite());
            ps.setInt   (4, m.getTauxHoraire());
            ps.setString(5, m.getLieu());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // UPDATE
    public void updateMedecin(Medecin m) {
        String sql = "UPDATE MEDECIN SET specialite = ?, taux_horaire = ?, lieu = ? " +
                     "WHERE idmed = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, m.getSpecialite());
            ps.setInt   (2, m.getTauxHoraire());
            ps.setString(3, m.getLieu());
            ps.setString(4, m.getIdmed());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // DELETE
    public void deleteMedecin(String idmed) {
        String sql = "DELETE FROM MEDECIN WHERE idmed = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idmed);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // COUNT
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM MEDECIN";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    // ── DISPONIBILITÉS ───────────────────────────────────────────────────────

    public void ajouterDisponibilite(String idmed, String jour,
                                      String heureDebut, String heureFin) {
        String sql = "INSERT INTO DISPONIBILITE (idmed, jour, heure_debut, heure_fin) " +
                     "VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idmed);
            ps.setString(2, jour);
            ps.setString(3, heureDebut);
            ps.setString(4, heureFin);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
    }

    // ✅ CORRIGÉ — retourne 4 éléments : { idmed, jour, heure_debut, heure_fin }
    // La JSP horaires.jsp attend : h[0]=idmed, h[1]=jour, h[2]=heure_debut, h[3]=heure_fin
    public List<String[]> getDisponibilites(String idmed) {
        List<String[]> liste = new ArrayList<>();
        String sql = "SELECT idmed, jour, heure_debut, heure_fin " +
                     "FROM DISPONIBILITE WHERE idmed = ? ORDER BY jour, heure_debut";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, idmed);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    liste.add(new String[]{
                        rs.getString("idmed"),       // h[0] — pour le lien prendreRdv
                        rs.getString("jour"),         // h[1] — affiché comme titre
                        rs.getString("heure_debut"),  // h[2] — heure début
                        rs.getString("heure_fin")     // h[3] — heure fin
                    });
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return liste;
    }

    // MAPPER
    private Medecin map(ResultSet rs) throws SQLException {
        Medecin m = new Medecin();
        m.setIdmed      (rs.getString("idmed"));
        m.setIdUser     (rs.getString("id_user"));
        m.setNommed     (rs.getString("nommed"));
        m.setEmail      (rs.getString("email"));
        m.setSpecialite (rs.getString("specialite"));
        m.setTauxHoraire(rs.getInt   ("taux_horaire"));
        m.setLieu       (rs.getString("lieu"));
        return m;
    }
}