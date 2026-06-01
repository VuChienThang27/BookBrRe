<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.BorrowDAO" %>
<%@ page import="model.BorrowItem" %>
<%@ page import="java.util.List" %>
<%
    String idReaderStr = request.getParameter("idReader");
    int idReader = 0;
    List<BorrowItem> items = null;
    if (idReaderStr != null && !idReaderStr.isEmpty()) {
        idReader = Integer.parseInt(idReaderStr);
        BorrowDAO dao = new BorrowDAO();
        items = dao.getBorrowedItemsByReader(idReader);
    }
%>
<html>
<head><title>Borrowed List View</title></head>
<body>
    <!-- Libra : librarian -->
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Borrowed List for Reader ID: <%= idReader %></h2>
    
    <!-- returnDate -->
    <p>Return Date Limit: <strong><%= request.getAttribute("returnDate") != null ? request.getAttribute("returnDate") : "2026-12-31" %></strong></p>

    <table border="1" cellpadding="5">
        <tr>
            <th>Item ID</th>
            <th>Book Name</th>
            <th>Status</th>
            <th>Book Info</th>
            <th>Action</th>
        </tr>
        <!-- outborrowItem : BorrowItem[] -->
        <% if (items != null) { 
            for(BorrowItem outborrowItem : items) { %>
            <tr>
                <td><%= outborrowItem.getID() %></td>
                <td><%= outborrowItem.getName() %></td>
                <td><%= outborrowItem.getStatus() %></td>
                <td>
                    <!-- subBookInfo : link -->
                    <a href="#" id="subBookInfo_<%= outborrowItem.getID() %>">subBookInfo link</a>
                </td>
                <td>
                    <!-- subReturn : link -->
                    <a href="ReturnView.jsp?itemId=<%= outborrowItem.getID() %>&idReader=<%= idReader %>" id="subReturn_<%= outborrowItem.getID() %>">subReturn link</a>
                </td>
            </tr>
        <%  }
           } %>
    </table>
    <br>
    <a href="ScanView.jsp">Scan Another Reader</a>
</body>
</html>
