package org.example.DAO;

import org.example.Util.DBconnection;
import org.example.Model.User;

import java.beans.Statement;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;


public class UserDAO {
    public void save(User user){
        String statement = "INSERT INTO users (name, email, password) VALUES (?,?,?)";


        try(Connection conn = DBconnection.getConnection()){

            PreparedStatement pr  = conn.prepareStatement(statement);

            pr.setString(1,user.getName());
            pr.setString(2,user.getEmail());
            pr.setString(3,user.getPassword());

            System.out.println(pr.executeUpdate());


        }catch (SQLException e){
            System.out.println("ERROR...");
        }
    }

    public User findUserByName(String name){
        String statement = "SELECT * FROM users WHERE name = ?";

        try(Connection conn = DBconnection.getConnection()){
            PreparedStatement pr = conn.prepareStatement(statement);
            pr.setString(1,name);

            ResultSet rs = pr.executeQuery();

            if(rs.next()){
                User u = new User();
                u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email"));
                u.setId(rs.getInt("id"));
                u.setPassword(rs.getString("password"));
                return u;
            }else{
                return null;
            }
        }catch(SQLException e) {
            System.out.println("ERROR...");
            return null;
        }
    }
}
