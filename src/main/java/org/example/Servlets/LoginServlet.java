package org.example.Servlets;

import org.example.DAO.UserDAO;
import org.example.Model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{

        String name= req.getParameter("name");
        String email = req.getParameter("email");
        String password =req.getParameter("password");

        UserDAO userDAO = new UserDAO();

        if(userDAO.findUserByName(name) != null && (userDAO.findUserByName(name).getPassword() == password) && (userDAO.findUserByName(name).getEmail() == email)){
            res.sendRedirect(req.getContextPath()+"/profile");
        }else{
            req.setAttribute("error","Имя, email или пароль введены неверно");
            req.getRequestDispatcher("/login.jsp").forward(req,res);
        }


    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}
