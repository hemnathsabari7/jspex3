
<%@ page import="in.kce.wad.model.CarRental" %>
<%@ page import="in.kce.wad.dao.CarRentalDAO" %>

<%
    request.setCharacterEncoding("UTF-8");

    CarRental c = new CarRental();

    c.setCarModel(request.getParameter("carModel"));
    c.setDays(Integer.parseInt(request.getParameter("days")));
    c.setRatePerDay(Double.parseDouble(request.getParameter("ratePerDay")));
    c.setDriver(request.getParameter("driver"));

    CarRentalDAO dao = new CarRentalDAO();
    dao.insertCar(c);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Record Saved</title>
</head>
<body>

    <h2>Record saved successfully!</h2>

    <a href="list.jsp">View Car Rental Records</a>

    <footer>
        <hr>
        Register Number: 721225ITDA14
        <br>
        Server Time: <%= new java.util.Date() %>
    </footer>

</body>
</html>

