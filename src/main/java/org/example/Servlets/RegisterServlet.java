package org.example.Servlets;

import org.example.DAO.UserDAO;
import org.example.Model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


        String name =request.getParameter("name");
        String password = request.getParameter("password");
        String email = request.getParameter("email");
        UserDAO userDAO = new UserDAO();



        if(userDAO.findUserByName(name)!=null){
            request.setAttribute("error", "Пользователь с таким именем уже существует");
            request.getRequestDispatcher("/register.jsp").forward(request,response);
        }else{
            User u = new User();
            u.setName(name);
            u.setPassword(password);
            u.setEmail(email);
            userDAO.save(u);
            response.sendRedirect(request.getContextPath()+"/login");
        }

    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }
}
