package com.cookbook.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;
import java.io.InputStream;

public class DBConnection {
    private static String url;
    private static String username;
    private static String password;

    static {
        try (InputStream in = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties p = new Properties();
            if (in != null) {
                p.load(in);
                url = p.getProperty("db.url");
                username = p.getProperty("db.username");
                password = p.getProperty("db.password");
            } else {
                // defaults for local dev
                url = "jdbc:mysql://localhost:3306/cookbook?useSSL=false&allowPublicKeyRetrieval=true";
                username = "root";
                password = "sathvik@123";
            }
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(url, username, password);
    }
}
