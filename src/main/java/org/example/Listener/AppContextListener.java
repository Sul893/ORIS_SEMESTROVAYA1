package org.example.Listener;

import org.example.Util.DBconnection;

import javax.servlet.*;
import javax.servlet.annotation.WebListener;
import java.sql.Connection;
import java.sql.SQLException;

@WebListener
public class AppContextListener implements ServletContextListener {

    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("=== Приложение запускается ===");
        try (Connection conn = DBconnection.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("✓ Подключение к базе данных успешно");
            }
        } catch (SQLException e) {
            System.out.println("✗ Ошибка подключения к БД: " + e.getMessage());
        }
    }

    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("=== Приложение остановлено ===");
    }
}
