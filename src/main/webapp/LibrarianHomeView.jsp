<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Librarian Home View</title></head>
<body>
    <!-- Libra : librarian attribute -->
    <p>Librarian (Libra): <strong>${sessionScope.libra != null ? sessionScope.libra : 'Admin'}</strong></p>
    <h2>Librarian Home View</h2>
    <hr>
    <ul>
        <!-- subBorrow : link (To Borrow Flow) -->
        <li><a href="ScanView.jsp?flow=borrow" id="subBorrow">Borrow Book Flow (Scan Reader)</a></li>
        <!-- subReturn : link (To Return Flow) -->
        <li><a href="ScanView.jsp?flow=return" id="subReturn">Return Book Flow (Scan Reader)</a></li>
    </ul>
</body>
</html>
