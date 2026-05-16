package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/job_portal?useSSL=false",
                "root",
                "Tejasri@16"
            );

            System.out.println("DB Connected Successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}