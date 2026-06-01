package dao;
import model.Payment;

public class PaymentDAO extends DAO {
    public PaymentDAO() { super(); }
    
    public Payment CreatePayment(Payment payment) {
        return payment;
    }
    
    public Payment getPayment(int id) {
        return new Payment();
    }
}
