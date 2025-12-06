package org.example.Util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBconnection{

    private static final String url = "jdbc:postgresql://localhost:5432/JunShop";
    
    private static final String user = "postgres";
    private static final String password = "20170927s";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("PostgreSQL драйвер не найден", e);
        }
        return DriverManager.getConnection(url,user,password);
    }
}
