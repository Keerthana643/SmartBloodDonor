package com.blooddonor.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.blooddonor.database.DBConnection;
import com.blooddonor.model.BloodRequest;

public class BloodRequestRepository {

    // 1. Add blood request
    public void addRequest(BloodRequest r) {

        String sql = "INSERT INTO blood_request "
                + "(patient_name, blood_group, location, status) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, r.patientName);
            ps.setString(2, r.bloodGroup);
            ps.setString(3, r.location);
            ps.setString(4, r.status);

            ps.executeUpdate();

            System.out.println("Request added successfully");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 2. Get all requests
    public List<BloodRequest> getAllRequests() {

        List<BloodRequest> list = new ArrayList<>();

        String sql = "SELECT * FROM blood_request";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                BloodRequest r = new BloodRequest();

                r.requestId = rs.getInt("request_id");
                r.patientName = rs.getString("patient_name");
                r.bloodGroup = rs.getString("blood_group");
                r.location = rs.getString("location");
                r.status = rs.getString("status");

                list.add(r);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    // 3. Update request status
    public void updateStatus(int id, String status) {

        String sql = "UPDATE blood_request "
                + "SET status = ? WHERE request_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, id);

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 4. Delete request
    public void deleteRequest(int id) {

        String sql = "DELETE FROM blood_request "
                + "WHERE request_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}