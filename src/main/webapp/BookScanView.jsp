<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Book Scan View</title></head>
<body>
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Scan Book To Borrow</h2>
    <form id="addBookForm" action="BorrowBookListView.jsp" method="post">
        <input type="hidden" name="idReader" value="<%= request.getParameter("idReader") %>">
        <label>Enter/Scan Book ID:</label>
        <input type="number" name="idBook" required>
        <br><br>
        <!-- subAddBook : link -->
        <a href="javascript:void(0)" onclick="document.getElementById('addBookForm').submit();" id="subAddBook">subAddBook</a>
    </form>
</body>
</html>
