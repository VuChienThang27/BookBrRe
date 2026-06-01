package dao;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class ReturnDAO extends DAO {
    public ReturnDAO() { super(); }
    
    // Transaction logic
    public boolean processReturnAction(int idReader, int itemId, int fee, String statusCondition) {
        try {
            con.setAutoCommit(false); 

            String sql1 = "UPDATE BorrowItem SET status = ? WHERE ID = ?";
            PreparedStatement ps1 = con.prepareStatement(sql1);
            ps1.setString(1, statusCondition.equals("Good") ? "Returned" : statusCondition);
            ps1.setInt(2, itemId);
            ps1.executeUpdate();

            String sql2 = "INSERT INTO Return (ReturnDate, idReader) VALUES (CURRENT_DATE, ?) RETURNING ID";
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps2.setInt(1, idReader);
            ResultSet rs2 = ps2.executeQuery();
            int idReturn = 0;
            if (rs2.next()) { idReturn = rs2.getInt(1); }

            String sql3 = "INSERT INTO ReturnedItem (name, ReturnedDate, fee, idReturn) VALUES ((SELECT name FROM BorrowItem WHERE ID=?), CURRENT_DATE, ?, ?)";
            PreparedStatement ps3 = con.prepareStatement(sql3);
            ps3.setInt(1, itemId);
            ps3.setInt(2, fee);
            ps3.setInt(3, idReturn);
            ps3.executeUpdate();

            String sql4 = "INSERT INTO Payment (Amount, idReturn, idReader) VALUES (?, ?, ?)";
            PreparedStatement ps4 = con.prepareStatement(sql4);
            ps4.setInt(1, fee);
            ps4.setInt(2, idReturn);
            ps4.setInt(3, idReader);
            ps4.executeUpdate();

            con.commit(); 
            return true;
        } catch (Exception e) {
            try { con.rollback(); } catch (Exception ex) {}
            e.printStackTrace();
            return false;
        }
    }
}