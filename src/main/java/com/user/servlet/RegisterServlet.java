package com.user.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;


@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        resp.setContentType("text/html");
        try {
            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String username = req.getParameter("username");
            String password = req.getParameter("password");
            String confirmPassword = req.getParameter("confirmPassword");

            HttpSession session = req.getSession();

            if (!password.equals(confirmPassword)) {
                session.setAttribute("failedMsg", "Password aur Confirm Password match nahi kar rahe!");
                resp.sendRedirect("register.jsp");
                return;
            }

            UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());

            boolean isAvailable = dao.checkUser(email);
            if (!isAvailable) {
                session.setAttribute("failedMsg", "Email already registered!");
                resp.sendRedirect("register.jsp");
                return;
            }

            // Email is available, proceed with registration
            User us = new User();
            us.setName(name);
            us.setEmail(email);
            us.setUsername(username);
            us.setPassword(password);

            boolean f = dao.userRegister(us);

            if (f) {
                session.setAttribute("succMsg", "Registration Successful");
                resp.sendRedirect("register.jsp");
            } else {
                session.setAttribute("failedMsg", "Something went wrong during registration!");
                resp.sendRedirect("register.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
