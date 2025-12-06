package org.example;
import org.example.Util.DBconnection;
import java.sql.Connection;
import java.sql.SQLException;

import org.example.DAO.UserDAO;
import org.example.Model.User;

public class Main {
    public static void main(String[] args) {
        
        try(Connection conn = DBconnection.getConnection()) {
            System.out.println("Connected to the database successfully.");
            User user = new User();
            UserDAO i = new UserDAO();
            i.save(user);
        }catch(SQLException e) {
            System.out.println("Connection failed: " + e.getMessage());
        }

    }
}