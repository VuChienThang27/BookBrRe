package model;
public class ReturnedItem {
    private Integer IID;
    private String name;
    private String ReturnedDate;
    private Integer fee;
    private Integer idReturn;
    
    public ReturnedItem() {}
    public Integer getIID() { return IID; }
    public void setIID(Integer IID) { this.IID = IID; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getReturnedDate() { return ReturnedDate; }
    public void setReturnedDate(String ReturnedDate) { this.ReturnedDate = ReturnedDate; }
    public Integer getFee() { return fee; }
    public void setFee(Integer fee) { this.fee = fee; }
    public Integer getIdReturn() { return idReturn; }
    public void setIdReturn(Integer idReturn) { this.idReturn = idReturn; }
}
