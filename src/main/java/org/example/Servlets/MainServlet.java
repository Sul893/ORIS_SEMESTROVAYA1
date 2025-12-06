package org.example.Servlets;

import org.example.DAO.ProductDAO;
import org.example.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class MainServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            ProductDAO productDAO = new ProductDAO();
            List<Product> products = productDAO.findAll();
            if (products == null) {
                products = new java.util.ArrayList<>();
            }

            request.setAttribute("products", products);
            request.getRequestDispatcher("/main.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Error: " + e.getMessage());
        }
    }
}
