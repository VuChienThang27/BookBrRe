package model;
public class Payment {
    private Integer id;
    private Integer Amount;
    private Integer idReturn;
    private Integer idReader;

    public Payment() {}
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public Integer getAmount() { return Amount; }
    public void setAmount(Integer Amount) { this.Amount = Amount; }
    public Integer getIdReturn() { return idReturn; }
    public void setIdReturn(Integer idReturn) { this.idReturn = idReturn; }
    public Integer getIdReader() { return idReader; }
    public void setIdReader(Integer idReader) { this.idReader = idReader; }
}
