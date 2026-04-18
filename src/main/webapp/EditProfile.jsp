<%@ page session="true" %>

<%
String user = (String) session.getAttribute("user");
String email = (String) session.getAttribute("email");

if(user == null){
    response.sendRedirect("login.html");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Profile</title>
<link rel="stylesheet" href="editprofile.css">
</head>
<body>

<div class="edit-container">
    <div class="edit-card">
        <h2>Edit Profile</h2>

        <form action="UpdateProfileServlet" method="post">

            <label>Full Name</label>
            <input type="text" name="fullname" value="<%= user %>" required>

            <label>Email</label>
            <input type="email" name="email" value="<%= email %>" required>

            <button type="submit">Save Changes</button>

        </form>
    </div>
</div>

</body>
</html>