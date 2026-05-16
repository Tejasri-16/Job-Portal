package dao;

import java.sql.*;

import util.DBConnection;

public class AdminDAO {

    public boolean login(String email, String password) {

        boolean status = false;

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT * FROM admin WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}