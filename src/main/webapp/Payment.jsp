<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
String hotelName = request.getParameter("hotelName");
String cost = request.getParameter("cost");

if(hotelName == null){
    response.sendRedirect("Hotel.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Secure Payment</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background: url("https://images.unsplash.com/photo-1556742049-0cfed4f6a45d")
                no-repeat center center/cover;
    position:relative;
}

/* Dark Overlay */
body::before{
    content:"";
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.6);
}

/* Payment Card */
.payment-card{
    position:relative;
    z-index:1;
    width:400px;
    background:white;
    padding:35px;
    border-radius:12px;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
    text-align:center;
}

.payment-card h2{
    margin-bottom:10px;
}

.payment-card p{
    margin-bottom:20px;
    color:#555;
}

/* Radio Styling */
.payment-options{
    text-align:left;
    margin-bottom:20px;
}

.payment-options label{
    display:block;
    margin-bottom:10px;
    cursor:pointer;
}

.payment-options input{
    margin-right:8px;
}

/* Button */
button{
    width:100%;
    padding:12px;
    border:none;
    background:#0f2027;
    color:white;
    font-size:16px;
    border-radius:25px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#1c3b4d;
}
</style>

</head>
<body>

<div class="payment-card">

    <h2>Secure Payment</h2>
    <p><strong>Hotel:</strong> <%= hotelName %></p>
    <p><strong>Total Amount:</strong> ₹<%= cost %></p>

    <form action="ConfirmBookingServlet" method="post">

        <input type="hidden" name="hotelName" value="<%= hotelName %>">
        <input type="hidden" name="cost" value="<%= cost %>">

        <div class="payment-options">
            <label>
                <input type="radio" name="payment" value="UPI" required>
                UPI
            </label>

            <label>
                <input type="radio" name="payment" value="Credit Card">
                Credit / Debit Card
            </label>

            <label>
                <input type="radio" name="payment" value="Net Banking">
                Net Banking
            </label>
        </div>

        <button type="submit">Pay Now</button>

    </form>

</div>

</body>
</html>