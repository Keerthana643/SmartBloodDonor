package com.blooddonor.service;

import java.sql.SQLException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

import com.blooddonor.model.Donor;
import com.blooddonor.repository.DonorRepository;

public class DonorService {

    public List<Donor> findMatchingDonors(
            String bloodGroup, String location) {

        DonorRepository repo = new DonorRepository();
        List<Donor> matched = new ArrayList<>();

        try {

            List<Donor> donors = repo.getAllDonors();

            for (Donor d : donors) {

                if (d.bloodGroup != null
                    && d.location != null
                    && d.availability != null
                    && bloodGroup != null
                    && location != null
                    && d.bloodGroup.trim().equalsIgnoreCase(bloodGroup.trim())
                    && d.location.trim().equalsIgnoreCase(location.trim())
                    && d.availability.trim().equalsIgnoreCase("Available")
                    && isEligible(d)) {

                    matched.add(d);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return matched;
    }

    private boolean isEligible(Donor d) {

        if (d.lastDonationDate == null) {
            return true;
        }

        long days = ChronoUnit.DAYS.between(
                d.lastDonationDate, LocalDate.now());

        return days >= 90;
    }
}