package com.blooddonor.service;

import java.sql.SQLException;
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

            // First priority: Same location
            for (Donor d : donors) {

                if (d.bloodGroup.equalsIgnoreCase(bloodGroup)
                    && d.availability.equalsIgnoreCase("Available")
                    && d.location.equalsIgnoreCase(location)) {

                    matched.add(d);
                }
            }

            // Second priority: Other locations
            for (Donor d : donors) {

                if (d.bloodGroup.equalsIgnoreCase(bloodGroup)
                    && d.availability.equalsIgnoreCase("Available")
                    && !d.location.equalsIgnoreCase(location)) {

                    matched.add(d);
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return matched;
    }
}