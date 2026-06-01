package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DAO {
    protected Connection con;

    public DAO() {
        String dbUrl = "jdbc:postgresql://localhost:5432/library_db";
        String user = "library_user";
        String pass = "library_password";

        try {
            Class.forName("org.postgresql.Driver");
            this.con = DriverManager.getConnection(dbUrl, user, pass);
            System.out.println("PostgreSQL Connected!");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
