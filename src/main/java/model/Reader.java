package model;
public class Reader {
    private Integer idCard;
    private String email;
    private Integer tel;
    private String fullname;
    private String note;

    public Reader() {}
    public Integer getIdCard() { return idCard; }
    public void setIdCard(Integer idCard) { this.idCard = idCard; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public Integer getTel() { return tel; }
    public void setTel(Integer tel) { this.tel = tel; }
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    public String getNote() { return note; }
    public void setNote(String note) { this.note = note; }
}
