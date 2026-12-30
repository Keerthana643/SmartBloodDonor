package com.blooddonor.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.blooddonor.database.DBConnection;
import com.blooddonor.model.Donor;

public class DonorRepository {

    // ADD DONOR
    public void addDonor(Donor d) throws SQLException {

        String sql = "INSERT INTO donor "
                + "(name, blood_group, location, contact_number, availability) "
                + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, d.name);
            ps.setString(2, d.bloodGroup);
            ps.setString(3, d.location);
            ps.setString(4, d.contactNumber);
            ps.setString(5, d.availability);

            ps.executeUpdate();
        }
    }

    // VIEW ALL DONORS
    public List<Donor> getAllDonors() throws SQLException {

        List<Donor> list = new ArrayList<>();

        String sql = "SELECT * FROM donor";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Donor d = new Donor();

                d.donorId = rs.getInt("donor_id");
                d.name = rs.getString("name");
                d.bloodGroup = rs.getString("blood_group");
                d.location = rs.getString("location");
                d.contactNumber = rs.getString("contact_number");
                d.availability = rs.getString("availability");

                list.add(d);
            }
        }

        return list;
    }

    // UPDATE AVAILABILITY
    public void updateAvailability(int id, String status)
            throws SQLException {

        String sql = "UPDATE donor SET availability = ? "
                + "WHERE donor_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, id);

            ps.executeUpdate();
        }
    }

    // DELETE DONOR
    public void deleteDonor(int id) throws SQLException {

        String sql = "DELETE FROM donor WHERE donor_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            ps.executeUpdate();
        }
    }
}