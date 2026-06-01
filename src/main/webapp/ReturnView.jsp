<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Return View</title></head>
<body>
    <p>Librarian (Libra): <strong><%= session.getAttribute("libra") != null ? session.getAttribute("libra") : "Admin" %></strong></p>
    <h2>Return View</h2>
    <p>Processing Return for BorrowItem ID: <%= request.getParameter("itemId") %></p>
    <form id="returnForm" action="PaymentView.jsp" method="post">
        <input type="hidden" name="idReader" value="<%= request.getParameter("idReader") %>">
        <input type="hidden" name="itemId" value="<%= request.getParameter("itemId") %>">
        <label>Condition Status:</label>
        <select name="status">
            <option value="Good">Good</option>
            <option value="Lost">Lost</option>
            <option value="Damaged">Damaged</option>
        </select><br><br>
        <label>Return Fee:</label>
        <input type="number" name="fee" value="0"><br><br>
        <!-- subPayment : link -->
        <a href="javascript:void(0)" onclick="document.getElementById('returnForm').submit();" id="subPayment">subPayment</a>
    </form>
</body>
</html>
