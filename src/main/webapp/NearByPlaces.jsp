<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"%>

<%
String user = (String) session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.html");
    return;
}

String city = request.getParameter("city");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Nearby Places</title>
<link rel="stylesheet" href="nearby.css">
</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>
    <div class="nav-center">Discover Hidden Gems Around You 🌍</div>
    <div class="nav-links">
        <a href="Dashboard.jsp">Dashboard</a>
    </div>
</div>

<!-- SEARCH -->
<div class="page-header">
    <h1>Find Nearby Places 📍</h1>

    <form method="get" action="NearByPlaces.jsp" class="location-form">
        <input type="text" name="city" placeholder="Enter City (Hyderabad / Bangalore / Ooty / Chennai / Delhi / Manali / Mumbai)" required>
        <button type="submit">Search</button>
    </form>
</div>

<% if(city != null){ %>

<div class="places-container">

<%
if(city.equalsIgnoreCase("Hyderabad")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?charminar,hyderabad">
        <h3>Charminar</h3>
        <p>Historical Monument</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?golconda,fort,hyderabad">
        <h3>Golconda Fort</h3>
        <p>Historic Fort</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?hussain,sagar,hyderabad">
        <h3>Hussain Sagar</h3>
        <p>Lake & Buddha Statue</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?ramoji,film,city">
        <h3>Ramoji Film City</h3>
        <p>Entertainment Destination</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Bangalore")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?lalbagh,garden,bangalore">
        <h3>Lalbagh Botanical Garden</h3>
        <p>Nature & Garden</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?cubbon,park,bangalore">
        <h3>Cubbon Park</h3>
        <p>Green Park</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?bangalore,palace">
        <h3>Bangalore Palace</h3>
        <p>Royal Palace</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?wonderla,amusement,park">
        <h3>Wonderla</h3>
        <p>Amusement Park</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Ooty")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?ooty,lake">
        <h3>Ooty Lake</h3>
        <p>Boating & Scenic</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?ooty,botanical,garden">
        <h3>Botanical Garden</h3>
        <p>Nature Park</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?doddabetta,peak">
        <h3>Doddabetta Peak</h3>
        <p>Highest Point in Ooty</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?ooty,tea,garden">
        <h3>Tea Gardens</h3>
        <p>Scenic Beauty</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Chennai")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?marina,beach,chennai">
        <h3>Marina Beach</h3>
        <p>Famous Beach</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?kapaleeshwarar,temple,chennai">
        <h3>Kapaleeshwarar Temple</h3>
        <p>Historic Temple</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?fort,st,george,chennai">
        <h3>Fort St. George</h3>
        <p>Colonial Monument</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?elliots,beach,chennai">
        <h3>Elliot's Beach</h3>
        <p>Relaxation Spot</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Delhi")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?india,gate,delhi">
        <h3>India Gate</h3>
        <p>War Memorial</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?red,fort,delhi">
        <h3>Red Fort</h3>
        <p>Historic Fort</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?qutub,minar">
        <h3>Qutub Minar</h3>
        <p>UNESCO Heritage Site</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?lotus,temple,delhi">
        <h3>Lotus Temple</h3>
        <p>Architectural Marvel</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Manali")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?solang,valley,manali">
        <h3>Solang Valley</h3>
        <p>Adventure Spot</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?rohtang,pass">
        <h3>Rohtang Pass</h3>
        <p>Mountain Pass</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?hadimba,temple">
        <h3>Hadimba Temple</h3>
        <p>Ancient Temple</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?old,manali">
        <h3>Old Manali</h3>
        <p>Scenic Town</p>
    </div>

<%
}else if(city.equalsIgnoreCase("Mumbai")){
%>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?gateway,of,india,mumbai">
        <h3>Gateway of India</h3>
        <p>Iconic Monument</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?marine,drive,mumbai">
        <h3>Marine Drive</h3>
        <p>Sea View Promenade</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?elephanta,caves">
        <h3>Elephanta Caves</h3>
        <p>Historic Caves</p>
    </div>

    <div class="place-card">
        <img src="https://source.unsplash.com/800x600/?juhu,beach,mumbai">
        <h3>Juhu Beach</h3>
        <p>Famous Beach</p>
    </div>

<%
}else{
%>

    <h2 style="text-align:center; margin-top:30px;">No Data Available for this City</h2>

<%
}
%>

</div>

<% } %>

</body>
</html>