package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Application;
import util.DBConnection;

public class ApplicationDAO {

    Connection con;

    // ✅ 1. SAVE APPLICATION
    public void saveApplication(Application app) {

        try {
            con = DBConnection.getConnection();

            String query = "INSERT INTO applications(email, job_title, resume, status) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, app.getEmail());
            ps.setString(2, app.getJobTitle());
            ps.setString(3, app.getResume());
            ps.setString(4, "pending"); // default

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ 2. GET ALL APPLICATIONS (ADMIN)
    public List<Application> getAllApplications() {

        List<Application> list = new ArrayList<>();

        try {
            con = DBConnection.getConnection();

            String sql = "SELECT * FROM applications";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Application app = new Application();

                app.setId(rs.getInt("id"));
                app.setEmail(rs.getString("email"));
                app.setJobTitle(rs.getString("job_title"));
                app.setResume(rs.getString("resume"));
                app.setStatus(rs.getString("status"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ 3. GET USER APPLICATIONS
    public List<Application> getUserApplications(String email) {

        List<Application> list = new ArrayList<>();

        try {
            con = DBConnection.getConnection();

            String sql = "SELECT * FROM applications WHERE email=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Application app = new Application();

                app.setId(rs.getInt("id"));
                app.setEmail(rs.getString("email"));
                app.setJobTitle(rs.getString("job_title"));
                app.setResume(rs.getString("resume"));
                app.setStatus(rs.getString("status"));

                list.add(app);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ 4. UPDATE STATUS (SHORTLIST / REJECT)
    public void updateStatus(int id, String status) {

        try {
            con = DBConnection.getConnection();

            String sql = "UPDATE applications SET status=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, id);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ 5. COUNT APPLICATIONS (🔥 REQUIRED FOR DASHBOARD)
    public int getApplicationCount() {

        int count = 0;

        try {
            con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM applications";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                count = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return count;
    }
}