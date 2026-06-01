package model;
import java.util.List;
public class Borrow {
    private Integer ID;
    private Integer totalAmont;
    private String BorrowDate;
    private Integer idReader;
    private List<BorrowItem> borrowItems; // Relational mapping

    public Borrow() {}
    // Getters and Setter
    public Integer getID() { return ID; }
    public void setID(Integer ID) { this.ID = ID; }
    public Integer getTotalAmont() { return totalAmont; }
    public void setTotalAmont(Integer totalAmont) { this.totalAmont = totalAmont; }
    public String getBorrowDate() { return BorrowDate; }
    public void setBorrowDate(String BorrowDate) { this.BorrowDate = BorrowDate; }
    public Integer getIdReader() { return idReader; }
    public void setIdReader(Integer idReader) { this.idReader = idReader; }
    public List<BorrowItem> getBorrowItems() { return borrowItems; }
    public void setBorrowItems(List<BorrowItem> borrowItems) { this.borrowItems = borrowItems; }
}
