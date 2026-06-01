<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Scan View</title></head>
<body>
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Scan Reader Card</h2>
    <!-- Determine Action based on flow -->
    <% 
        String actionUrl = "";
        String flowType = request.getParameter("flow");
        if ("borrow".equals(flowType)) {
            actionUrl = "ReaderDetailView.jsp";
        } else {
            actionUrl = "BorrowedListView.jsp";
        }
    %>
    <form id="scanForm" action="<%= actionUrl %>" method="get">
        <label>Enter Reader ID (Card Number):</label>
        <input type="number" name="idReader" required>
        <br><br>
        <% if ("borrow".equals(flowType)) { %>
            <!-- Scan : link -->
            <a href="javascript:void(0)" onclick="document.getElementById('scanForm').submit();" id="Scan">Scan (Ti?p t?c Mu?n)</a>
        <% } else { %>
            <!-- subBorrowList : link -->
            <a href="javascript:void(0)" onclick="document.getElementById('scanForm').submit();" id="subBorrowList">subBorrowList (Ti?p t?c Tr?)</a>
        <% } %>
    </form>
    <br><a href="LibrarianHomeView.jsp">Back to Home</a>
</body>
</html>
