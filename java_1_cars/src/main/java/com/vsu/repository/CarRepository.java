package com.vsu.repository;


import com.vsu.Entity.Car;
import com.vsu.exception.DBException;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CarRepository {
    private static final String INSERT_CAR_QUERY = "INSERT INTO cars (profile_id, number, year, vehicle_passport,vehicle_registration_certificate) VALUES (?, ?, ?, ?,?)";
    private static final String FIND_BY_ID_QUERY = "SELECT * FROM cars WHERE id = ?";
    private static final String FIND_BY_PROFILE_ID_QUERY = "SELECT * FROM cars WHERE profile_id = ?";
    private static final String UPDATE_QUERY = "UPDATE cars SET number = ?, year = ?, vehicle_passport = ?, vehicle_registration_certificate = ? WHERE id = ?";
    private static final String DELETE_QUERY = "DELETE FROM cars WHERE id = ?";

    public boolean save(Car car) {
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement stmt = conn.prepareStatement(INSERT_CAR_QUERY)) {
            stmt.setLong(1, car.getProfileId());
            stmt.setString(2, car.getNumber());
            stmt.setInt(3, car.getYear());
            stmt.setString(4, car.getVehiclePassport());
            stmt.setString(5, car.getVehicleRegistration());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DBException(e);
        }
    }

    public Car findById(Long id) {
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement stmt = conn.prepareStatement(FIND_BY_ID_QUERY)) {
            stmt.setLong(1, id);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return getCarFromResultSet(rs);
            }
            return null;
        } catch (SQLException e) {
            throw new DBException(e);
        }
    }

    public List<Car> getCarsByProfileId(Long id) {
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement stmt = conn.prepareStatement(FIND_BY_PROFILE_ID_QUERY)) {
            stmt.setLong(1, id);
            ResultSet rs = stmt.executeQuery();
            List<Car> cars = new ArrayList<>();
            while (rs.next()) {
                cars.add(getCarFromResultSet(rs));
            }
            return cars;
        } catch (SQLException e) {
            throw new DBException(e);
        }
    }

    private Car getCarFromResultSet(ResultSet rs) throws SQLException {
        Car car = new Car();
        car.setId(rs.getLong("id"));
        car.setProfileId(rs.getLong("profile_id"));
        car.setNumber(rs.getString("number"));
        car.setYear(rs.getInt("year"));
        car.setVehiclePassport(rs.getString("vehicle_passport"));
        car.setVehicleRegistration(rs.getString("vehicle_registration_certificate"));
        return car;
    }


    public boolean update(Car car) {
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement stmt = conn.prepareStatement(UPDATE_QUERY)) {
            stmt.setString(1, car.getNumber());
            stmt.setInt(2, car.getYear());
            stmt.setString(3, car.getVehiclePassport());
            stmt.setString(4, car.getVehicleRegistration());
            stmt.setLong(5, car.getId());
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DBException(e);
        }
    }

    public boolean delete(Long id) {
        try (Connection conn = ConnectionFactory.getConnection(); PreparedStatement stmt = conn.prepareStatement(DELETE_QUERY)) {
            stmt.setLong(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            throw new DBException(e);
        }
    }
}