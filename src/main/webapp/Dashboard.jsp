<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
String user = (String) session.getAttribute("user");
String email = (String) session.getAttribute("email");

String action = request.getParameter("action");
if("logout".equals(action)){
    session.invalidate();
    response.sendRedirect("Home.html");
    return;
}

if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ExploreEase Dashboard</title>
<link rel="stylesheet" href="dashboard.css">
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>

    <div class="profile">
        <div class="profile-btn" onclick="toggleMenu()">Profile ▾</div>

        <div class="dropdown" id="dropdownMenu">
            <p><strong><%= user %></strong></p>
            <p><%= email %></p>
            <hr>
            <a href="EditProfile.jsp">Edit Profile</a>
            <a href="Dashboard.jsp?action=logout">Logout</a>
        </div>
    </div>
</div>

<!-- FIRST SECTION -->
<section class="features-wrapper">
    <div class="features-section">

        <div class="feature-card">
            <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945">
            <h3>🏨 Hotel Booking</h3>
            <p>Find and book luxury or budget hotels at the best prices.</p>
            <button onclick="location.href='Hotel.jsp'">Explore</button>
        </div>

        <div class="feature-card">
            <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836">
            <h3>🍽 Food Ordering</h3>
            <p>Order delicious food from top-rated restaurants nearby.</p>
           <button onclick="location.href='Food.jsp'">Explore</button>
        </div>

        <div class="feature-card">
            <img src="https://images.unsplash.com/photo-1501785888041-af3ef285b470">
            <h3>✈ Vehicle Booking.</h3>
            <p>Plan your perfect trip with customized itineraries.</p>
            <button onclick="location.href='vehicle.jsp'">Explore</button>
        </div>

        <div class="feature-card">
            <img src="https://images.unsplash.com/photo-1526772662000-3f88f10405ff">
            <h3>📍 Nearby Places</h3>
            <p>Discover amazing attractions and hidden gems near you.</p>
            <button onclick="location.href='NearByPlaces.jsp'">Explore</button>
        </div>

    </div>
</section>

<!-- SECOND SECTION -->
<section class="motivation-section">
    <div class="motivation-content">
        <h2>Your Journey Begins Here 🌍</h2>
        <p>
            Traveling isn’t just about visiting places — it’s about discovering yourself,
            creating unforgettable memories, and experiencing the beauty of the world.
            Plan smart, travel confidently, and explore endlessly with ExploreEase.
        </p>
    </div>
</section>

<script>
function toggleMenu(){
    var menu = document.getElementById("dropdownMenu");
    menu.style.display = menu.style.display === "block" ? "none" : "block";
}
</script>

</body>
</html>