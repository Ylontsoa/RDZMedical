package com.rdzmedical.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String HOST     = "shuttle.proxy.rlwy.net";
    private static final String PORT     = "22628";
    private static final String DATABASE = "railway";
    private static final String USER     = "root";
    private static final String PASSWORD = "HNwZsLHCdPEVwmxiPHOXzNoDVhOTTsse";

    private static final String URL =
        "jdbc:mysql://" + HOST + ":" + PORT + "/" + DATABASE
        + "?useSSL=false"
        + "&allowPublicKeyRetrieval=true"
        + "&useUnicode=true"
        + "&characterEncoding=UTF-8"
        + "&serverTimezone=UTC";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("Connexion Railway réussie !");
        } catch (ClassNotFoundException e) {
            System.out.println("Driver MySQL introuvable !");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Erreur de connexion Railway !");
            e.printStackTrace();
        }
        return conn;
    }
}