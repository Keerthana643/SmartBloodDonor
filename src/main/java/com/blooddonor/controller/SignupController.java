package com.blooddonor.controller;

import java.io.IOException;

import com.blooddonor.model.User;
import com.blooddonor.repository.UserRepository;
import com.blooddonor.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/signup")
public class SignupController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            UserRepository repo = new UserRepository();

            if (repo.getUserByEmail(email) != null) {
                response.sendRedirect("signup.jsp?error=exists");
                return;
            }

            User user = new User();
            user.setName(name);
            user.setEmail(email);
            user.setPasswordHash(
                    PasswordUtil.hashPassword(password));

            repo.addUser(user);

            response.sendRedirect("login.jsp?success=registered");

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}