<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="dao.ReturnDAO" %>
<%
    int idReader = Integer.parseInt(request.getParameter("idReader"));
    int itemId = Integer.parseInt(request.getParameter("itemId"));
    int fee = Integer.parseInt(request.getParameter("fee"));
    String status = request.getParameter("status");

    // JSP acting as controller mapping exactly to the class diagrams
    ReturnDAO rDao = new ReturnDAO();
    boolean success = rDao.processReturnAction(idReader, itemId, fee, status);
%>
<html>
<head><title>Payment View</title></head>
<body>
    <!-- Libra : librarian -->
    <p>Librarian: <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Payment View</h2>
    
    <!-- outPayment : Payment -->
    <fieldset>
        <legend>outPayment details</legend>
        <p>Reader ID: <%= idReader %></p>
        <p>Returned Item ID: <%= itemId %></p>
        <p><strong>Total Amount (Fee): $<%= fee %></strong></p>
    </fieldset>
    
    <hr>
    <% if(success) { %>
        <p style="color: green; font-weight: bold;">Return and Payment Processed Successfully!</p>
    <% } else { %>
        <p style="color: red; font-weight: bold;">Failed to process return. Check logs!</p>
    <% } %>
    
    <a href="LibrarianHomeView.jsp">Return to Home</a>
</body>
</html>
