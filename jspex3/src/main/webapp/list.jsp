
<%@ page import="java.util.List" %>
<%@ page import="in.kce.wad.model.CarRental" %>
<%@ page import="in.kce.wad.dao.CarRentalDAO" %>

<!DOCTYPE html>
<html>
<head>
    <title>Car Rental Details</title>
</head>
<body>

<h2>Car Rental Details</h2>

<table border="1" cellpadding="10">

<tr>
    <th>ID</th>
    <th>Car Model</th>
    <th>Days</th>
    <th>Rate Per Day</th>
    <th>Driver</th>
</tr>

<%
    CarRentalDAO dao = new CarRentalDAO();
    List<CarRental> list = dao.getAllCars();

    for (CarRental c : list) {
%>

<tr>
    <td><%= c.getId() %></td>
    <td><%= c.getCarModel() %></td>
    <td><%= c.getDays() %></td>
    <td><%= c.getRatePerDay() %></td>
    <td><%= c.getDriver() %></td>
</tr>

<%
    }
%>

</table>

<br>
<a href="add.html">Add Another Car</a>

<footer>
    <hr>
    Register Number: YOUR REGISTER NUMBER
    <br>
    Server Time: <%= new java.util.Date() %>
</footer>

</body>
</html>
