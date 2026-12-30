package com.blooddonor.controller;

import java.io.IOException;

import com.blooddonor.model.BloodRequest;
import com.blooddonor.repository.BloodRequestRepository;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addRequest")
public class BloodRequestController extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        BloodRequest r = new BloodRequest();

        r.patientName = request.getParameter("patientName");
        r.bloodGroup = request.getParameter("bloodGroup");
        r.location = request.getParameter("location");
        r.status = "Pending";

        BloodRequestRepository repo =
                new BloodRequestRepository();

        repo.addRequest(r);

        response.sendRedirect("index.html");
    }
}