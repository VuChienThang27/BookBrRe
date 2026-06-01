<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Slip Out View</title></head>
<body>
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Borrow Slip Output</h2>
    <fieldset>
        <legend>Borrow Slip</legend>
        <p>Reader ID: <%= request.getParameter("idReader") %></p>
        <p>Slip Generared Time: <%= new java.util.Date() %></p>
        <p>Status: Successfully Borrowed</p>
    </fieldset>
    <br>
    <!-- subSlipOut : link -->
    <a href="javascript:void(0)" onclick="window.print()" id="subSlipOut">subSlipOut</a>
    <br><br>
    <a href="LibrarianHomeView.jsp">Finish & Return to Home</a>
</body>
</html>
