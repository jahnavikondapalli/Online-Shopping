package com.shopping.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    // MySQL Configuration
    private static final String MYSQL_URL =
        "jdbc:mysql://localhost:3306/flipkart_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&autoReconnect=true";
    private static final String MYSQL_USER = "root";
    private static final String MYSQL_PASS = "root"; // change to your MySQL password if needed

    // Oracle XE Configuration (Alternative)
    private static final String ORACLE_URL = "jdbc:oracle:thin:@localhost:1521:XE";
    private static final String ORACLE_USER = "system";
    private static final String ORACLE_PASS = "system";

    private static boolean mysqlDriverLoaded = false;
    private static boolean oracleDriverLoaded = false;

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            mysqlDriverLoaded = true;
        } catch (ClassNotFoundException e) {
            // MySQL driver not found
        }

        try {
            Class.forName("oracle.jdbc.OracleDriver");
            oracleDriverLoaded = true;
        } catch (ClassNotFoundException e) {
            // Oracle driver not found
        }
    }

    private DBConnection() {}

    /**
     * Attempts to obtain a live database connection.
     * Tries MySQL first, then Oracle XE if MySQL fails.
     */
    public static Connection getConnection() throws SQLException {
        if (mysqlDriverLoaded) {
            try {
                return DriverManager.getConnection(MYSQL_URL, MYSQL_USER, MYSQL_PASS);
            } catch (SQLException e) {
                // If MySQL fails, try Oracle if loaded
                if (oracleDriverLoaded) {
                    try {
                        return DriverManager.getConnection(ORACLE_URL, ORACLE_USER, ORACLE_PASS);
                    } catch (SQLException ignored) {
                        // fallback to original error
                    }
                }
                throw e;
            }
        } else if (oracleDriverLoaded) {
            return DriverManager.getConnection(ORACLE_URL, ORACLE_USER, ORACLE_PASS);
        }
        throw new SQLException("No JDBC Driver found for MySQL or Oracle.");
    }

    /**
     * Utility method to quickly check if a live database is reachable.
     */
    public static boolean isAvailable() {
        try (Connection c = getConnection()) {
            return c != null && !c.isClosed();
        } catch (Exception e) {
            return false;
        }
    }
}
