<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="dao.DashboardDAO" %>
<%
    HttpSession sessionObj = request.getSession(false);
    if(sessionObj == null || sessionObj.getAttribute("name") == null){
        response.sendRedirect("login.jsp");
        return;
    }
    String name = sessionObj.getAttribute("name").toString();
    int userId = (int) sessionObj.getAttribute("userId");
    int totalConnections = DashboardDAO.getConnectionsCount(userId);
    int pendingRequests  = DashboardDAO.getPendingRequests(userId);
    int skillsCount      = DashboardDAO.getSkillsCount(userId);
    String avatarName    = (name != null) ? name : "User";
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Dashboard | Campus Match</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/dashboard.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
</head>
<body>

<header>
  <div class="container header">
    <div class="logo">Campus Match</div>
    <nav>
      <a href="LogoutServlet">Logout</a>
    </nav>
  </div>
</header>

<div class="dashboard-wrapper">

  <!-- PROFILE SECTION -->
  <div class="profile-card">
    <div class="profile-left">
      <img src="https://ui-avatars.com/api/?name=<%= avatarName %>&background=8c1230&color=fff" class="dashboard-avatar">
    </div>
    <div class="profile-right">
      <h2>Welcome, <%= name %></h2>
      <p>Build connections. Share skills. Grow together.</p>
    </div>
  </div>

  <!-- BANNER BUTTONS -->
  <div class="match-section">
    <a href="match.jsp" class="match-btn">
      <div class="match-btn-left">
        <span class="match-btn-label"><i class="fa-solid fa-bolt"></i> Discover</span>
        <span class="match-btn-title">Find Your Matches</span>
        <span class="match-btn-sub">See students who complement your skills</span>
      </div>
      <div class="match-btn-arrow"><i class="fa-solid fa-arrow-right"></i></div>
    </a>
    <a href="requests.jsp" class="match-btn">
      <div class="match-btn-left">
        <span class="match-btn-label"><i class="fa-solid fa-envelope"></i> Inbox</span>
        <span class="match-btn-title">View Requests</span>
        <span class="match-btn-sub">Manage your pending connection requests</span>
      </div>
      <div class="match-btn-arrow"><i class="fa-solid fa-arrow-right"></i></div>
    </a>
  </div>

  <!-- STATS SECTION -->
  <div class="stats-section">
   <a href="connections.jsp" style="text-decoration:none;">
  <div class="stat-card">
    <h3><%= totalConnections %></h3>
    <p>Connections</p>
  </div>
</a>
    <div class="stat-card">
      <h3><%= pendingRequests %></h3>
      <p>Pending Requests</p>
    </div>
    <div class="stat-card">
      <h3><%= skillsCount %></h3>
      <p>Skills Added</p>
    </div>
  </div>

  <!-- QUICK ACTIONS -->
  <div class="menu-section">
    <a href="editProfile.jsp" class="menu-card">
      <h3>My Profile</h3>
      <p>View & update personal details</p>
    </a>
    <a href="discover.jsp" class="menu-card">
      <h3>Discover Skills</h3>
      <p>Find students by skills</p>
    </a>
    <a href="requests.jsp" class="menu-card">
      <h3>Requests</h3>
      <p>Manage connection requests</p>
    </a>
    <a href="LogoutServlet" class="menu-card logout-card">
      <h3>Logout</h3>
      <p>Sign out securely</p>
    </a>
  </div>

  <!-- RECENT ACTIVITY -->
  <%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>

<div class="activity-section">
    <h3>Recent Activity</h3>
    <ul>

<%
try {
    Connection con = DBConnector.getConnection();

    // ? 1. Latest Skill
    PreparedStatement ps1 = con.prepareStatement(
        "SELECT skill_name FROM skills WHERE user_id=? ORDER BY skill_id DESC LIMIT 1"
    );
    ps1.setInt(1, userId);
    ResultSet rs1 = ps1.executeQuery();

    if(rs1.next()){
%>
        <li>? You added skill: <b><%= rs1.getString("skill_name") %></b></li>
<%
    }

    // ? 2. Latest Connection
    PreparedStatement ps2 = con.prepareStatement(
        "SELECT u.name FROM connections c " +
        "JOIN users u ON (u.id = c.user1_id OR u.id = c.user2_id) " +
        "WHERE (c.user1_id=? OR c.user2_id=?) AND c.status='accepted' AND u.id != ? " +
        "ORDER BY c.connection_id DESC LIMIT 1"
    );

    ps2.setInt(1, userId);
    ps2.setInt(2, userId);
    ps2.setInt(3, userId);

    ResultSet rs2 = ps2.executeQuery();

    if(rs2.next()){
%>
        <li>? You connected with <b><%= rs2.getString("name") %></b></li>
<%
    }

    // ? 3. Latest Request
    PreparedStatement ps3 = con.prepareStatement(
        "SELECT u.name FROM connections c " +
        "JOIN users u ON u.id = c.user1_id " +
        "WHERE c.user2_id=? AND c.status='pending' " +
        "ORDER BY c.connection_id DESC LIMIT 1"
    );

    ps3.setInt(1, userId);

    ResultSet rs3 = ps3.executeQuery();

    if(rs3.next()){
%>
        <li>? <b><%= rs3.getString("name") %></b> sent you a request</li>
<%
    }

} catch(Exception e){
    e.printStackTrace();
}
%>

    </ul>
</div>

</div>
</body>
</html>
