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
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            UserRepository repo = new UserRepository();
            User user = repo.getUserByEmail(email);

            if (user != null &&
                PasswordUtil.verifyPassword(
                        password, user.getPasswordHash())) {

                HttpSession session = request.getSession();
                session.setAttribute("user", user.getName());

                response.sendRedirect("dashboard.jsp");

            } else {
                response.sendRedirect("login.jsp?error=invalid");
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}