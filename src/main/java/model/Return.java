package model;
import java.util.List;
public class Return {
    private Integer ID;
    private String ReturnDate;
    private List<ReturnedItem> returnedItems;
    private Integer idReader;

    public Return() {}
    
    // Core method as in diagram
    public boolean returnBook() {
        // Logic for returning book
        return true;
    }

    public Integer getID() { return ID; }
    public void setID(Integer ID) { this.ID = ID; }
    public String getReturnDate() { return ReturnDate; }
    public void setReturnDate(String ReturnDate) { this.ReturnDate = ReturnDate; }
    public List<ReturnedItem> getReturnedItems() { return returnedItems; }
    public void setReturnedItems(List<ReturnedItem> returnedItems) { this.returnedItems = returnedItems; }
    public Integer getIdReader() { return idReader; }
    public void setIdReader(Integer idReader) { this.idReader = idReader; }
}
