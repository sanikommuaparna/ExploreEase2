<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
String user = (String) session.getAttribute("user");
if(user == null){
    response.sendRedirect("Dashboard.html");
    return;
}

String pickup = request.getParameter("pickup");
String drop = request.getParameter("drop");

int otp = 0;
if(pickup != null && drop != null){
    otp = (int)(Math.random()*9000) + 1000;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vehicle Booking</title>
<link rel="stylesheet" href="vehicle.css">
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>
    <div class="nav-center">Safe • Fast • Reliable Rides</div>
    <div class="nav-links">
        <a href="Dashboard.jsp">Dashboard</a>
    </div>
</div>

<!-- SEARCH SECTION -->
<div class="search-section">
    <h1>Book Your Ride 🚗</h1>

    <form method="get" action="vehicle.jsp" class="search-form">
        <input type="text" name="pickup" placeholder="Pickup Location" required>
        <input type="text" name="drop" placeholder="Drop Location" required>
        <button type="submit">Search Ride</button>
    </form>
</div>

<% if(pickup != null && drop != null){ %>

<div class="ride-container">

    <!-- BIKE -->
    <div class="ride-card">
        <h3>🛵 Bike</h3>
        <p>Driver: Ravi</p>
        <p>Vehicle No: TS09 BK 4567</p>
        <p>Time: 10 mins</p>
        <p>Cost: ₹120</p>
        <p>OTP: <span class="otp"><%= otp %></span></p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Bike Ride">
            <input type="hidden" name="cost" value="120">
            <button type="submit">Book Ride</button>
        </form>
    </div>

    <!-- AUTO -->
    <div class="ride-card">
        <h3>🚕 Auto</h3>
        <p>Driver: Suresh</p>
        <p>Vehicle No: TS10 AU 8899</p>
        <p>Time: 15 mins</p>
        <p>Cost: ₹180</p>
        <p>OTP: <span class="otp"><%= otp %></span></p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Auto Ride">
            <input type="hidden" name="cost" value="180">
            <button type="submit">Book Ride</button>
        </form>
    </div>

    <!-- CAR -->
    <div class="ride-card">
        <h3>🚗 Car</h3>
        <p>Driver: Mahesh</p>
        <p>Vehicle No: TS11 CA 2345</p>
        <p>Time: 20 mins</p>
        <p>Cost: ₹250</p>
        <p>OTP: <span class="otp"><%= otp %></span></p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Car Ride">
            <input type="hidden" name="cost" value="250">
            <button type="submit">Book Ride</button>
        </form>
    </div>

</div>

<% } %>

</body>
</html>