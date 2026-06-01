package dao;
import model.Borrow;
import model.BorrowItem;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class BorrowDAO extends DAO {
    public BorrowDAO() { super(); }
    
    // Get borrowed books
    public List<BorrowItem> getBorrowedItemsByReader(int readerId) {
        List<BorrowItem> list = new ArrayList<>();
        String sql = "SELECT bi.ID, bi.name, bi.status, bi.idBorrow, bi.idBook " +
                     "FROM BorrowItem bi JOIN Borrow b ON bi.idBorrow = b.ID " +
                     "WHERE b.idReader = ? AND bi.status = 'Borrowed'";
        try {
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, readerId);
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                BorrowItem item = new BorrowItem();
                item.setID(rs.getInt("ID"));
                item.setName(rs.getString("name"));
                item.setStatus(rs.getString("status"));
                item.setIdBorrow(rs.getInt("idBorrow"));
                item.setIdBook(rs.getInt("idBook"));
                list.add(item);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}