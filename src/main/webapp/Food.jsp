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
<title>Food Ordering</title>
<link rel="stylesheet" href="food.css">
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>

    <div class="nav-center">
        <span>Fresh • Fast • Delicious</span>
    </div>

    <div class="nav-links">
        <a href="Dashboard.jsp">Dashboard</a>
        <a href="Hotel.jsp">Hotels</a>
        <a href="Food.jsp">Food</a>
    </div>
</div>

<!-- HEADER -->
<div class="page-header">
    <h1>Order Delicious Food 🍽</h1>
    <p>Choose your favorite meals and get them delivered hot & fresh.</p>
</div>

<!-- FOOD CONTAINER -->
<div class="food-container">

    <!-- FOOD 1 -->
    <div class="food-card">
        <img src="https://images.unsplash.com/photo-1604908176997-4312d8b9a4d2?auto=format&fit=crop&w=800&q=80">
        <h3>Paneer Butter Masala</h3>
        <p>Type: Veg 🟢</p>
        <p>Cost: ₹250</p>
        <p>Delivery Time: 30 mins</p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Paneer Butter Masala">
            <input type="hidden" name="cost" value="250">
            <button type="submit">Order Food</button>
        </form>
    </div>

    <!-- FOOD 2 -->
    <div class="food-card">
        <img src="https://images.unsplash.com/photo-1605475120999-7f7fda3b0e7d?auto=format&fit=crop&w=800&q=80">
        <h3>Chicken Biryani</h3>
        <p>Type: Non-Veg 🔴</p>
        <p>Cost: ₹320</p>
        <p>Delivery Time: 35 mins</p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Chicken Biryani">
            <input type="hidden" name="cost" value="320">
            <button type="submit">Order Food</button>
        </form>
    </div>

    <!-- FOOD 3 -->
    <div class="food-card">
        <img src="https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=800&q=80">
        <h3>Veg Burger</h3>
        <p>Type: Veg 🟢</p>
        <p>Cost: ₹150</p>
        <p>Delivery Time: 20 mins</p>

        <form action="Payment.jsp" method="post">
            <input type="hidden" name="hotelName" value="Veg Burger">
            <input type="hidden" name="cost" value="150">
            <button type="submit">Order Food</button>
        </form>
    </div>

</div>

</body>
</html>