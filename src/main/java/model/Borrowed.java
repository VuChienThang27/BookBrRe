package model;
public class Borrowed {
    private Integer ID;
    private String BorrowDate;
    private Integer amount;
    private Integer idReader;

    public Borrowed() {}
    public Integer getID() { return ID; }
    public void setID(Integer ID) { this.ID = ID; }
    public String getBorrowDate() { return BorrowDate; }
    public void setBorrowDate(String BorrowDate) { this.BorrowDate = BorrowDate; }
    public Integer getAmount() { return amount; }
    public void setAmount(Integer amount) { this.amount = amount; }
    public Integer getIdReader() { return idReader; }
    public void setIdReader(Integer idReader) { this.idReader = idReader; }
}
