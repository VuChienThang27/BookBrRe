package dao;
import model.Reader;

public class ReaderDAO extends DAO {
    public ReaderDAO() { super(); }
    
    public Reader getReader(int idReader) {
        return new Reader();
    }
    
    // B? sung
    public boolean addReader(Reader reader) { return false; }
    public boolean updateReader(Reader reader) { return false; }
}
