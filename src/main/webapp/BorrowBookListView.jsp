<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Borrow Book List View</title></head>
<body>
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Borrow Book List View</h2>
    <table border="1" id="tblBookList">
        <tr><th>Book ID</th><th>Title</th><th>Action</th></tr>
        <tr>
            <td><%= request.getParameter("idBook") %></td>
            <td>Java Programming</td>
            <td>Added</td>
        </tr>
    </table>
    <br>
    <a href="BookScanView.jsp?idReader=<%= request.getParameter("idReader") %>">Scan Another Book</a>
    <br><br>
    <form id="confirmBorrowForm" action="SlipOutView.jsp" method="post">
        <input type="hidden" name="idReader" value="<%= request.getParameter("idReader") %>">
        <!-- subBorrow : link -->
        <a href="javascript:void(0)" onclick="document.getElementById('confirmBorrowForm').submit();" id="subBorrow">subBorrow</a>
    </form>
</body>
</html>
