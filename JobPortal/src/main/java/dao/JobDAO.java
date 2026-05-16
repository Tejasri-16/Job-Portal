package dao;

import java.sql.*;
import java.util.*;

import model.Job;
import util.DBConnection;

public class JobDAO {

    // ✅ ADD JOB
    public void addJob(Job job) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO jobs(title, description, role, salary) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, job.getTitle());
            ps.setString(2, job.getDescription());
            ps.setString(3, job.getRole());
            ps.setString(4, job.getSalary());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ GET ALL JOBS
    public List<Job> getAllJobs() {

        List<Job> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM jobs";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Job job = new Job();

                job.setId(rs.getInt("id"));
                job.setTitle(rs.getString("title"));
                job.setDescription(rs.getString("description"));
                job.setRole(rs.getString("role"));
                job.setSalary(rs.getString("salary"));

                list.add(job);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ✅ DELETE JOB
    public void deleteJob(int id) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "DELETE FROM jobs WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ UPDATE JOB
    public void updateJob(Job job) {
        try {
            Connection con = DBConnection.getConnection();

            String sql = "UPDATE jobs SET title=?, description=?, role=?, salary=? WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, job.getTitle());
            ps.setString(2, job.getDescription());
            ps.setString(3, job.getRole());
            ps.setString(4, job.getSalary());
            ps.setInt(5, job.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ COUNT JOBS (🔥 YOUR REQUIRED METHOD)
    public int getJobCount() {

        int count = 0;

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT COUNT(*) FROM jobs";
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