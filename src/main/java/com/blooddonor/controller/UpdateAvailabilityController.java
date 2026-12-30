package com.blooddonor.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.blooddonor.repository.DonorRepository;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateAvailability")
public class UpdateAvailabilityController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int donorId;

        try {
            donorId = Integer.parseInt(
                    request.getParameter("donorId"));
        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid donor ID");
            return;
        }

        String contactNumber =
                request.getParameter("contactNumber");

        String status = request.getParameter("status");

        if (!"Available".equals(status)
                && !"Not Available".equals(status)) {
            response.sendError(400, "Invalid status");
            return;
        }

        DonorRepository repo = new DonorRepository();

        try {

            boolean updated = repo.updateAvailability(
                    donorId, contactNumber, status);

            if (!updated) {
                response.sendError(400,
                        "Donor ID or contact number does not match");
                return;
            }

        } catch (SQLException e) {

            throw new ServletException(
                    "Unable to update availability", e);
        }

        response.sendRedirect("index.html");
    }
}