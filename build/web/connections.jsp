<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%
Integer userId = (Integer) session.getAttribute("userId");
if(userId == null){
    response.sendRedirect("login.jsp");
    return;
}
Connection con = DBConnector.getConnection();
PreparedStatement ps = con.prepareStatement(
    "SELECT u.id, u.name, u.email FROM connections c " +
    "JOIN users u ON (u.id = c.user1_id OR u.id = c.user2_id) " +
    "WHERE (c.user1_id=? OR c.user2_id=?) AND c.status='accepted' AND u.id != ?"
);
ps.setInt(1, userId);
ps.setInt(2, userId);
ps.setInt(3, userId);
ResultSet rs = ps.executeQuery();

java.util.List<java.util.Map<String,String>> connections = new java.util.ArrayList<>();
while(rs.next()){
    java.util.Map<String,String> row = new java.util.HashMap<>();
    row.put("id",    String.valueOf(rs.getInt("id")));
    row.put("name",  rs.getString("name"));
    row.put("email", rs.getString("email"));
    connections.add(row);
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>My Connections | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link rel="stylesheet" href="connections.css">
</head>
<body>
<header>
  <div class="header">
    <div class="logo">Campus Match</div>
    <nav>
      <a href="dashboard.jsp">Dashboard</a>
      <a href="LogoutServlet">Logout</a>
    </nav>
  </div>
</header>

<div class="container">
  <div class="page-hero">
    <div class="page-hero-icon"><i class="fa-solid fa-user-group"></i></div>
    <div>
      <h2 class="heading">My Connections</h2>
      <p class="heading-sub"><%= connections.size() %> active connection<%= connections.size() != 1 ? "s" : "" %></p>
    </div>
  </div>

  <% if(connections.isEmpty()){ %>
    <div class="empty-state">
      <i class="fa-solid fa-user-slash empty-icon"></i>
      <p>No connections yet. Start discovering people and send requests!</p>
      <a href="discover.jsp" class="empty-btn">Discover People</a>
    </div>
  <% } else { %>
    <div class="people-grid">
    <% for(java.util.Map<String,String> c : connections){ %>
      <div class="people-card">
        <img src="https://ui-avatars.com/api/?name=<%= c.get("name") %>&background=8c1230&color=fff&size=64" class="people-avatar" alt="<%= c.get("name") %>">
        <div class="people-info">
          <h3><%= c.get("name") %></h3>
          <p><%= c.get("email") %></p>
        </div>
        <div class="people-actions">
          <a href="viewProfile.jsp?id=<%= c.get("id") %>" class="btn-outline-sm"><i class="fa-solid fa-user"></i> Profile</a>
          <a href="chat.jsp?id=<%= c.get("id") %>"        class="btn-solid-sm"><i class="fa-solid fa-comment"></i> Chat</a>
        </div>
      </div>
    <% } %>
    </div>
  <% } %>
</div>
</body>
</html>
