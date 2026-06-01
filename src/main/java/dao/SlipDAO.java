package dao;
import model.Slip;
public class SlipDAO extends DAO {
    public SlipDAO() { super(); }
    public Slip getSlip(int id) {
        Slip slip = new Slip();
        slip.setId(id);
        return slip;
    }
}