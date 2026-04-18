<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
String user = (String) session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hotel Booking</title>
<link rel="stylesheet" href="hotel.css">
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>
    <div class="nav-links">
        <a href="Dashboard.jsp">Dashboard</a>
    </div>
</div>
<h2 class="title">Find Your Perfect Stay..</h2>
<h2 class="title">Choose from premium hotels, luxury resorts, and budget-friendly stays tailored for your comfort.</h2>
<div class="hotel-container">
    <!-- HOTEL 1 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945">
        <h3>Royal Palace Hotel</h3>
        <p>Room Type: AC</p>
        <p>Cost: ₹3000 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Royal Palace Hotel">
            <input type="hidden" name="cost" value="3000">
            <button type="submit">Book</button>
        </form>
    </div>

    <!-- HOTEL 2 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1551882547-ff40c63fe5fa">
        <h3>Comfort Stay</h3>
        <p>Room Type: Non-AC</p>
        <p>Cost: ₹1500 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Comfort Stay">
            <input type="hidden" name="cost" value="1500">
            <button type="submit">Book</button>
        </form>
    </div>

    <!-- HOTEL 3 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1542314831-068cd1dbfeeb">
        <h3>Sea View Resort</h3>
        <p>Room Type: AC Deluxe</p>
        <p>Cost: ₹4500 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Sea View Resort">
            <input type="hidden" name="cost" value="4500">
            <button type="submit">Book</button>
        </form>
    </div>

    <!-- HOTEL 4 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1578683010236-d716f9a3f461">
        <h3>Mountain Retreat</h3>
        <p>Room Type: Non-AC</p>
        <p>Cost: ₹2000 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Mountain Retreat">
            <input type="hidden" name="cost" value="2000">
            <button type="submit">Book</button>
        </form>
    </div>

    <!-- HOTEL 5 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427">
        <h3>City Lights Hotel</h3>
        <p>Room Type: Executive AC</p>
        <p>Cost: ₹3500 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="City Lights Hotel">
            <input type="hidden" name="cost" value="3500">
            <button type="submit">Book</button>
        </form>
    </div>

    <!-- HOTEL 6 -->
    <div class="hotel-card">
        <img src="https://images.unsplash.com/photo-1568495248636-6432b97bd949?auto=format&fit=crop&w=800&q=80">
        <h3>Grand Heritage Inn</h3>
        <p>Room Type: AC Suite</p>
        <p>Cost: ₹5000 / night</p>
        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Grand Heritage Inn">
            <input type="hidden" name="cost" value="5000">
            <button type="submit">Book</button>
        </form>
    </div>
   <div class="hotel-card">
    <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=800&q=80">
    <h3>Sunrise Luxury Suites</h3>
    <p>Room Type: Premium AC</p>
    <p>Cost: ₹4200 / night</p>
    <form action="Payment.jsp" method="post">
        <input type="hidden" name="hotelName" value="Sunrise Luxury Suites">
        <input type="hidden" name="cost" value="4200">
        <button type="submit">Book</button>
    </form>
</div>
<div class="hotel-card">
    <img src="https://images.unsplash.com/photo-1595526114035-0d45ed16cfbf?auto=format&fit=crop&w=800&q=80">
    <h3>Lakeview Residency</h3>
    <p>Room Type: AC Deluxe</p>
    <p>Cost: ₹3800 / night</p>
    <form action="Payment.jsp" method="post">
        <input type="hidden" name="hotelName" value="Lakeview Residency">
        <input type="hidden" name="cost" value="3800">
        <button type="submit">Book</button>
    </form>
</div>
</div>

</body>
</html>