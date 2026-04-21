<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%
int otherUser = Integer.parseInt(request.getParameter("userId"));
Connection con = DBConnector.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT name, email FROM users WHERE id=?"
);
ps.setInt(1, otherUser);
ResultSet rs = ps.executeQuery();
String name = "", email = "";
if(rs.next()){
    name  = rs.getString("name");
    email = rs.getString("email");
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>It's a Match! | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="matchSuccess.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<!-- HEADER -->
<header>
  <div class="header">
    <div class="logo">Campus Match</div>
    <nav>
      <a href="match.jsp">Matches</a>
      <a href="dashboard.jsp">Dashboard</a>
    </nav>
  </div>
</header>

<div class="container">

  <!-- CELEBRATION BANNER -->
  <div class="match-popup">
    <span class="match-icon"><i class="fa-solid fa-heart" style="color:rgba(244, 242, 242, 1.00);"></i></span>
    <h1>It's a Match!</h1>
    <p>You and <b><%= name %></b> can now connect and collaborate</p>
  </div>

  <!-- PROFILE CARD -->
  <div class="match-card">
    <div class="left">
      <img src="https://ui-avatars.com/api/?name=<%= name %>&background=8c1230&color=fff&size=60"
           class="avatar" alt="<%= name %>">
      <div>
        <h3><%= name %></h3>
        <p><%= email %></p>
      </div>
    </div>
    <div class="actions">
      <a href="viewProfile.jsp?id=<%= otherUser %>" class="btn view">View Profile</a>
      <a href="chat.jsp?id=<%= otherUser %>"        class="btn connect"><i class="fa-solid fa-comment"></i> Chat</a>
    </div>
  </div>

</div>
</body>
</html>
