package model;
public class Book {
    private Integer ID;
    private String name;
    private String author;
    private Integer price;

    public Book() {}
    public Integer getID() { return ID; }
    public void setID(Integer ID) { this.ID = ID; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }
    public Integer getPrice() { return price; }
    public void setPrice(Integer price) { this.price = price; }
}
