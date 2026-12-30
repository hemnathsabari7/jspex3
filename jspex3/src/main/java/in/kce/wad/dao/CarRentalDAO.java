
package in.kce.wad.dao;

import java.sql.*;
import java.util.*;
import in.kce.wad.model.CarRental;
import in.kce.wad.util.DBUtil;

public class CarRentalDAO {

    // Insert car rental record
    public void insertCar(CarRental c) throws Exception {

        String sql = "INSERT INTO CAR_RENTAL "
                   + "(car_model, days, rate_per_day, driver) "
                   + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getCarModel());
            ps.setInt(2, c.getDays());
            ps.setDouble(3, c.getRatePerDay());
            ps.setString(4, c.getDriver());

            ps.executeUpdate();
        }
    }

    // Display all car rental records
    public List<CarRental> getAllCars() throws Exception {

        List<CarRental> list = new ArrayList<>();

        String sql = "SELECT * FROM CAR_RENTAL ORDER BY id";

        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                CarRental c = new CarRental();

                c.setId(rs.getInt("id"));
                c.setCarModel(rs.getString("car_model"));
                c.setDays(rs.getInt("days"));
                c.setRatePerDay(rs.getDouble("rate_per_day"));
                c.setDriver(rs.getString("driver"));

                list.add(c);
            }
        }

        return list;
    }
}
