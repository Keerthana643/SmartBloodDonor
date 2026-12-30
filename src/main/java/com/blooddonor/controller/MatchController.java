package com.blooddonor.controller;

import java.io.IOException;
import java.util.List;

import com.blooddonor.model.Donor;
import com.blooddonor.service.DonorService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/matchDonors")
public class MatchController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String bloodGroup = request.getParameter("bloodGroup");
        String location = request.getParameter("location");

        DonorService service = new DonorService();

        List<Donor> donors =
                service.findMatchingDonors(bloodGroup, location);

        request.setAttribute("matchedDonors", donors);

        request.getRequestDispatcher("/matches.jsp")
                .forward(request, response);
    }
}