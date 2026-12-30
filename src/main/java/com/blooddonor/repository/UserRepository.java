package com.blooddonor.repository;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.blooddonor.database.DBConnection;
import com.blooddonor.model.User;

public class UserRepository {

    // CREATE ACCOUNT
    public void addUser(User u) throws SQLException {

        String sql = "INSERT INTO users "
                + "(name, email, password_hash) "
                + "VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPasswordHash());

            ps.executeUpdate();
        }
    }

    // FIND USER BY EMAIL
    public User getUserByEmail(String email)
            throws SQLException {

        String sql = "SELECT * FROM users WHERE email = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    User u = new User();

                    u.setUserId(rs.getInt("user_id"));
                    u.setName(rs.getString("name"));
                    u.setEmail(rs.getString("email"));
                    u.setPasswordHash(
                            rs.getString("password_hash"));

                    return u;
                }
            }
        }

        return null;
    }
}