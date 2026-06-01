package model;
public class BorrowItem {
    private Integer ID;
    private String name;
    private String status;
    private Integer idBorrow;
    private Integer idBook;

    public BorrowItem() {}
    // Getters and Setters...
    public Integer getID() { return ID; }
    public void setID(Integer ID) { this.ID = ID; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public Integer getIdBorrow() { return idBorrow; }
    public void setIdBorrow(Integer idBorrow) { this.idBorrow = idBorrow; }
    public Integer getIdBook() { return idBook; }
    public void setIdBook(Integer idBook) { this.idBook = idBook; }
}
