<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8" session="true"%>

<%
String user = (String) session.getAttribute("user");
String hotel = (String) session.getAttribute("hotelName");
String cost = (String) session.getAttribute("cost");
String payment = (String) session.getAttribute("payment");

if(user == null){
    response.sendRedirect("login.html");
    return;
}

if(hotel == null){
    response.sendRedirect("Hotel.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking Receipt</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    height:100vh;
    background:url("https://images.unsplash.com/photo-1507525428034-b723cf961d3e")
               no-repeat center center/cover;
    position:relative;
}

/* Overlay */
body::before{
    content:"";
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.6);
    z-index:0;
}

/* NAVBAR */
.navbar{
    position:relative;
    z-index:1;
    display:flex;
    justify-content:space-between;
    align-items:center;
    padding:15px 40px;
    background:#0f2027;
    color:white;
}

.logo{
    font-size:22px;
    font-weight:bold;
}

.nav-links a{
    color:white;
    text-decoration:none;
    margin-left:20px;
}

/* RECEIPT CARD */
.receipt-container{
    position:relative;
    z-index:1;
    height:calc(100vh - 70px);
    display:flex;
    justify-content:center;
    align-items:center;
}

.receipt-box{
    width:420px;
    background:white;
    padding:35px;
    border-radius:15px;
    box-shadow:0 15px 35px rgba(0,0,0,0.3);
    text-align:center;
}

.receipt-box h2{
    color:green;
    margin-bottom:20px;
}

.receipt-box p{
    margin:10px 0;
    font-size:16px;
}

button{
    margin-top:25px;
    padding:12px 30px;
    border:none;
    background:#ff8c00;
    color:white;
    border-radius:25px;
    cursor:pointer;
}

button:hover{
    background:#e67600;
}
</style>

</head>
<body>

<!-- NAVBAR -->
<div class="navbar">
    <div class="logo">ExploreEase</div>
    <div class="nav-links">
        <a href="Hotel.jsp">Back to Hotels</a>
        <a href="Dashboard.jsp">Dashboard</a>
    </div>
</div>

<!-- RECEIPT CONTENT -->
<div class="receipt-container">
    <div class="receipt-box">

        <h2>Booking Confirmed ✅</h2>

        <p><strong>User:</strong> <%= user %></p>
        <p><strong>Hotel:</strong> <%= hotel %></p>
        <p><strong>Amount Paid:</strong> ₹<%= cost %></p>
        <p><strong>Payment Method:</strong> <%= payment %></p>

        <button onclick="window.print()">Download Receipt</button>

    </div>
</div>

</body>
</html>