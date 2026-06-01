package dao;
import model.Book;
import java.util.List;
import java.util.ArrayList;

public class BookDAO extends DAO {
    public BookDAO() { super(); }
    
    public List<Book> getBookList() {
        return new ArrayList<>(); // Execute SQL Select
    }
    
    public Book getBook(int id) {
        return new Book(); // Execute SQL Select by ID
    }

    public boolean addBook(Book book) { return false; }
    public boolean updateBook(Book book) { return false; }
    public boolean deleteBook(int id) { return false; }
}