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
    "JOIN users u ON c.user1_id = u.id " +
    "WHERE c.user2_id=? AND c.status='pending'"
);
ps.setInt(1, userId);
ResultSet rs = ps.executeQuery();

// Buffer results so we can check empty state
java.util.List<java.util.Map<String,String>> requests = new java.util.ArrayList<>();
while(rs.next()){
    java.util.Map<String,String> row = new java.util.HashMap<>();
    row.put("id",    String.valueOf(rs.getInt("id")));
    row.put("name",  rs.getString("name"));
    row.put("email", rs.getString("email"));
    requests.add(row);
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Requests | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="requests.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<!-- HEADER -->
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

  <h2 class="heading">Connection Requests</h2>
  <p class="heading-sub"><%= requests.size() %> pending request<%= requests.size() != 1 ? "s" : "" %></p>

  <% if(requests.isEmpty()){ %>
    <div class="no-requests">
      <p><i class="fa-regular fa-envelope-open"></i> No pending connection requests right now.</p>
    </div>
  <% } else {
      for(java.util.Map<String,String> r : requests){ %>
    <div class="request-card">
      <div class="request-left">
        <img
          src="https://ui-avatars.com/api/?name=<%= r.get("name") %>&background=8c1230&color=fff&size=56"
          class="request-avatar"
          alt="<%= r.get("name") %>">
        <div class="request-info">
          <h3><%= r.get("name") %></h3>
          <p><%= r.get("email") %></p>
        </div>
      </div>
      <div class="actions">
        <a href="HandleRequestServlet?senderId=<%= r.get("id") %>&action=accept" class="btn accept"><i class="fa-solid fa-check"></i> Accept</a>
        <a href="HandleRequestServlet?senderId=<%= r.get("id") %>&action=reject" class="btn reject"><i class="fa-solid fa-xmark"></i> Reject</a>
      </div>
    </div>
  <% } } %>

</div>
</body>
</html>
