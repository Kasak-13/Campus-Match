<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%@ page import="java.util.*" %>
<%@ page import="dao.SkillsDAO" %>
<%
String idParam = request.getParameter("id");
if(idParam == null){
    response.sendRedirect("dashboard.jsp");
    return;
}
int userId = Integer.parseInt(idParam);
Connection con = DBConnector.getConnection();

PreparedStatement ps = con.prepareStatement(
    "SELECT name, email FROM users WHERE id=?"
);
ps.setInt(1, userId);
ResultSet rs = ps.executeQuery();
String name = "", email = "";
if(rs.next()){
    name = rs.getString("name");
    email = rs.getString("email");
}

List<String> haveSkills  = SkillsDAO.getSkillsByType(userId, "have");
List<String> learnSkills = SkillsDAO.getSkillsByType(userId, "learn");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><%= name %> | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="viewProfile.css">
</head>
<body>

<!-- HEADER -->
<header>
  <div class="header">
    <div class="logo">Campus Match</div>
    <nav>
      <a href="discover.jsp">Discover</a>
      <a href="dashboard.jsp">Dashboard</a>
    </nav>
  </div>
</header>

<div class="container">

  <!-- PROFILE HERO -->
  <div class="profile-header">
    <img src="https://ui-avatars.com/api/?name=<%= name %>&background=8c1230&color=fff&size=100" alt="<%= name %>">
    <div class="profile-info">
      <h2><%= name %></h2>
      <p><%= email %></p>
    </div>
  </div>

  <!-- SKILLS ? two columns -->
  <div class="skills-grid">
    <div class="card">
      <h3>Skills I Have</h3>
      <div class="skills-list">
        <% for(String s : haveSkills){ %>
          <span class="skill have"><%= s %></span>
        <% } %>
      </div>
    </div>

    <div class="card">
      <h3>Skills I Want to Learn</h3>
      <div class="skills-list">
        <% for(String s : learnSkills){ %>
          <span class="skill learn"><%= s %></span>
        <% } %>
      </div>
    </div>
  </div>

  <!-- PROJECTS ? full width, two-column grid inside -->
  <div class="card full">
    <h3>Projects</h3>
    <div class="projects-list">
    <%
    PreparedStatement ps2 = con.prepareStatement(
        "SELECT * FROM projects WHERE user_id=?"
    );
    ps2.setInt(1, userId);
    ResultSet rs2 = ps2.executeQuery();
    while(rs2.next()){
    %>
      <div class="project-card">
        <h4><%= rs2.getString("project_title") %></h4>
        <p><%= rs2.getString("project_description") %></p>
        <a href="<%= rs2.getString("project_link") %>" target="_blank">View Project</a>
      </div>
    <% } %>
    </div>
  </div>

</div>
</body>
</html>
