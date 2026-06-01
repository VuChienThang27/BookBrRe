<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Reader Detail View</title></head>
<body>
    <!-- Libra : librarian -->
    <p>Librarian (Libra): <strong>${sessionScope.libra != null ? sessionScope.libra : 'Admin'}</strong></p>
    <h2>Reader Detail View</h2>
    
    <!-- outReaderInfo : Reader -->
    <fieldset>
        <legend>outReaderInfo</legend>
        <p>Reader ID: <%= request.getParameter("idReader") %></p>
        <p>Name: Nguyen Van A</p>
    </fieldset>

    <!-- tblBorrowedList : table & outBorrowedList : BorrowedList[] -->
    <h3>Currently Borrowed Books</h3>
    <table border="1" id="tblBorrowedList">
        <tr><th>ID</th><th>Borrow Date</th><th>Amount</th></tr>
        <!-- Mock Data for outBorrowedList -->
        <tr><td>1</td><td>2026-05-20</td><td>1</td></tr>
    </table>
    
    <br>
    <!-- Scan : link (Goes to BookScanView) -->
    <a href="BookScanView.jsp?idReader=<%= request.getParameter("idReader") %>" id="Scan">Scan Next Book (Scan link)</a>
</body>
</html>
