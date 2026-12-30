package com.blooddonor.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;

import com.blooddonor.model.Donor;
import com.blooddonor.repository.DonorRepository;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addDonor")
public class DonorController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Donor d = new Donor();

        d.name = request.getParameter("name");
        d.bloodGroup = request.getParameter("bloodGroup");
        d.location = request.getParameter("location");
        d.contactNumber = request.getParameter("contactNumber");

        String date = request.getParameter("lastDonationDate");

        if (date != null && !date.isEmpty()) {
            d.lastDonationDate = LocalDate.parse(date);
        }

        d.availability = "Available";

        DonorRepository repo = new DonorRepository();

        try {

            repo.addDonor(d);

        } catch (SQLException e) {

            throw new ServletException("Unable to save donor", e);
        }

        response.sendRedirect("index.html");
    }
}