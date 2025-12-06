package org.example.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import org.example.Util.DBconnection;
import org.example.model.Product;

public class ProductDAO {

    private static final String select =  "SELECT id, name, description, price, image_url, user_id, created_at FROM products";
    private static final String insert = "INSERT INTO products (name, description, price, image_url, user_id) VALUES (?, ?, ?, ?, ?)";
    private static final String delete = "DELETE FROM products WHERE id = ?";
    private static final String update = "UPDATE products SET name = ?, description = ?, price = ?, image_url = ?, user_id = ? WHERE id = ?";


    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();

        try (Connection conn = DBconnection.getConnection()){
            PreparedStatement pr = conn.prepareStatement(select);
            ResultSet rs = pr.executeQuery();
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setDescription(rs.getString("description"));
                p.setPrice(rs.getBigDecimal("price"));
                p.setImageUrl(rs.getString("image_url"));
                p.setUserId(rs.getLong("user_id"));
                p.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());

                products.add(p);
            }

        } catch (SQLException e) {
            System.out.println("Ошибка при загрузке товаров: " + e.getMessage());
        }

        return products;
    }


    public void save(Product product) {
        try (Connection conn = DBconnection.getConnection();
             PreparedStatement pr = conn.prepareStatement(insert)) {

            pr.setString(1, product.getName());
            pr.setString(2, product.getDescription());
            pr.setBigDecimal(3, product.getPrice());
            pr.setString(4, product.getImageUrl());
            pr.setLong(5, product.getUserId());

            pr.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Ошибка при сохранении товара: " + e.getMessage());
        }
    }

    public void remove(int id) {
        try (Connection conn = DBconnection.getConnection();
             PreparedStatement pr = conn.prepareStatement(delete)) {

            pr.setInt(1, id);
            pr.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Ошибка при удалении товара: " + e.getMessage());
        }
    }


    public void update(Product product) {
        try (Connection conn = DBconnection.getConnection();
             PreparedStatement pr = conn.prepareStatement(update)) {

            pr.setString(1, product.getName());
            pr.setString(2, product.getDescription());
            pr.setBigDecimal(3, product.getPrice());
            pr.setString(4, product.getImageUrl());
            pr.setLong(5, product.getUserId());
            pr.setLong(6, product.getId());

            pr.executeUpdate();

        } catch (SQLException e) {
            System.out.println("Ошибка при обновлении товара: " + e.getMessage());
        }
    }
}
