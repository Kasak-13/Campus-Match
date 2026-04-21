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
    "SELECT id, name, email FROM users WHERE id != ?"
);
ps.setInt(1, userId);
ResultSet rs = ps.executeQuery();

java.util.List<java.util.Map<String,String>> people = new java.util.ArrayList<>();
while(rs.next()){
    java.util.Map<String,String> row = new java.util.HashMap<>();
    row.put("id",    String.valueOf(rs.getInt("id")));
    row.put("name",  rs.getString("name"));
    row.put("email", rs.getString("email"));
    people.add(row);
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Discover | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link rel="stylesheet" href="discover.css">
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
    <div class="page-hero-icon"><i class="fa-solid fa-compass"></i></div>
    <div>
      <h2 class="heading">Discover People</h2>
      <p class="heading-sub"><%= people.size() %> student<%= people.size() != 1 ? "s" : "" %> on Campus Match</p>
    </div>
  </div>

  <% if(people.isEmpty()){ %>
    <div class="empty-state">
      <i class="fa-solid fa-users-slash empty-icon"></i>
      <p>No other students found yet. Check back soon!</p>
    </div>
  <% } else { %>
    <div class="people-grid">
    <% for(java.util.Map<String,String> p : people){ %>
      <div class="people-card">
        <img src="https://ui-avatars.com/api/?name=<%= p.get("name") %>&background=8c1230&color=fff&size=64" class="people-avatar" alt="<%= p.get("name") %>">
        <div class="people-info">
          <h3><%= p.get("name") %></h3>
          <p><%= p.get("email") %></p>
        </div>
        <div class="people-actions">
          <a href="viewProfile.jsp?id=<%= p.get("id") %>"       class="btn-outline-sm"><i class="fa-solid fa-user"></i> Profile</a>
          <a href="SendRequestServlet?id=<%= p.get("id") %>"    class="btn-solid-sm"><i class="fa-solid fa-user-plus"></i> Connect</a>
        </div>
      </div>
    <% } %>
    </div>
  <% } %>
</div>
</body>
</html>
