<%@ page import="dao.SkillsDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="model.ProfileFetcher" %>
<%@ page import="dto.ProfileDTO" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>
<%
Integer userId = (Integer) session.getAttribute("userId");

if(userId == null){
    response.sendRedirect("login.jsp");
    return;
}

ProfileFetcher fetcher = new ProfileFetcher();
ProfileDTO user = fetcher.getProfile(userId);
if(user == null){ user = new ProfileDTO(); }

String name = (String) session.getAttribute("name");

List<String> haveSkills  = SkillsDAO.getSkillsByType(userId, "have");
List<String> learnSkills = SkillsDAO.getSkillsByType(userId, "learn");

String error   = request.getParameter("error");
String success = request.getParameter("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Edit Profile | Campus Match</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="editProfile.css">
</head>
<body>

<header>
  <div class="container header">
    <div class="logo">Campus Match</div>
    <nav>
      <a href="dashboard.jsp">Dashboard</a>
      <a href="LogoutServlet">Logout</a>
    </nav>
  </div>
</header>

<div class="profile-wrapper">

  <!-- PROFILE HEADER -->
  <div class="profile-header">
    <img src="https://ui-avatars.com/api/?name=<%= user.getName() != null ? user.getName() : "User" %>&background=8c1230&color=fff&size=120" alt="Profile">
    <h2><%= name %></h2>
    <p>Manage your personal information and skills</p>
  </div>

  <!-- BASIC DETAILS -->
  <div class="card">
    <h3>Edit Basic Details</h3>
    <form action="UpdateProfile" method="post">
      <input type="text"  name="name"          placeholder="Full Name"            value="<%= user.getName()          != null ? user.getName()          : "" %>">
      <input type="email" name="email"         placeholder="Email Address"        value="<%= user.getEmail()         != null ? user.getEmail()         : "" %>">
      <input type="text"  name="enrollment_no" placeholder="Enrollment Number"    value="<%= user.getEnrollment_no() != null ? user.getEnrollment_no() : "" %>">

      <select name="department" required>
        <option value="">Select Department</option>
        <option value="B.Tech" <%= "B.Tech".equals(user.getDepartment()) ? "selected" : "" %>>B.Tech</option>
        <option value="M.Tech" <%= "M.Tech".equals(user.getDepartment()) ? "selected" : "" %>>M.Tech</option>
        <option value="BCA"    <%= "BCA".equals(user.getDepartment())    ? "selected" : "" %>>BCA</option>
        <option value="MCA"    <%= "MCA".equals(user.getDepartment())    ? "selected" : "" %>>MCA</option>
      </select>

      <select name="branch">
        <option value="">Select Branch (Optional)</option>
        <option value="CSE"       <%= "CSE".equals(user.getBranch())       ? "selected" : "" %>>CSE</option>
        <option value="IT"        <%= "IT".equals(user.getBranch())        ? "selected" : "" %>>IT</option>
        <option value="Civil Engg"<%= "Civil Engg".equals(user.getBranch())? "selected" : "" %>>Civil Engineering</option>
        <option value="ECE"       <%= "ECE".equals(user.getBranch())       ? "selected" : "" %>>ECE</option>
        <option value="ME"        <%= "ME".equals(user.getBranch())        ? "selected" : "" %>>Mechanical</option>
        <option value="AE"        <%= "AE".equals(user.getBranch())        ? "selected" : "" %>>Automobile</option>
        <option value="FTS"       <%= "FTS".equals(user.getBranch())       ? "selected" : "" %>>FTS</option>
      </select>

      <select name="year" required>
        <option value="">Select Year</option>
        <option value="1" <%= "1".equals(user.getYear()) ? "selected" : "" %>>1st Year</option>
        <option value="2" <%= "2".equals(user.getYear()) ? "selected" : "" %>>2nd Year</option>
        <option value="3" <%= "3".equals(user.getYear()) ? "selected" : "" %>>3rd Year</option>
        <option value="4" <%= "4".equals(user.getYear()) ? "selected" : "" %>>4th Year</option>
      </select>

      <select name="gender" required>
        <option value="">Select Gender</option>
        <option value="Male"   <%= "Male".equals(user.getGender())   ? "selected" : "" %>>Male</option>
        <option value="Female" <%= "Female".equals(user.getGender()) ? "selected" : "" %>>Female</option>
        <option value="Other"  <%= "Other".equals(user.getGender())  ? "selected" : "" %>>Other</option>
      </select>

      <button type="submit">Update Details</button>
    </form>
  </div>

  <!-- SKILLS I HAVE -->
  <div class="card">
    <h3>Skills I Have</h3>
    <form action="AddSkillServlet" method="post">
      <select name="skillName" required>
        <option value="">Select Skill</option>
        <option value="Java">Java</option>
        <option value="Python">Python</option>
        <option value="Full Stack">Full Stack</option>
        <option value="UI/UX">UI/UX</option>
        <option value="Machine Learning">Machine Learning</option>
        <option value="Data Science">Data Science</option>
        <option value="Android Development">Android Development</option>
      </select>
      <input type="hidden" name="skillType" value="have">
      <button type="submit">Add Skill</button>
    </form>

    <div class="skills-list">
      <% for(String skill : haveSkills){ %>
        <span class="skill-tag have">
          <%= skill %>
          <form method="post" action="DeleteSkillServlet" style="display:inline;margin:0;padding:0;">
            <input type="hidden" name="skill" value="<%= skill %>">
            <input type="hidden" name="type"  value="have">
            <button type="submit" class="delete-btn" onclick="return confirm('Remove this skill?')">&times;</button>
          </form>
        </span>
      <% } %>
    </div>
  </div>

  <!-- SKILLS I WANT TO LEARN -->
  <div class="card">
    <h3>Skills I Want to Learn</h3>
    <form action="AddSkillServlet" method="post">
      <select name="skillName" required>
        <option value="">Select Skill</option>
        <option value="Java">Java</option>
        <option value="Python">Python</option>
        <option value="Full Stack">Full Stack</option>
        <option value="UI/UX">UI/UX</option>
        <option value="Machine Learning">Machine Learning</option>
        <option value="Data Science">Data Science</option>
        <option value="Android Development">Android Development</option>
      </select>
      <input type="hidden" name="skillType" value="learn">
      <button type="submit">Add Skill</button>
    </form>

    <div class="skills-list">
      <% for(String skill : learnSkills){ %>
        <span class="skill-tag learn">
          <%= skill %>
          <form method="post" action="DeleteSkillServlet" style="display:inline;margin:0;padding:0;">
            <input type="hidden" name="skill" value="<%= skill %>">
            <input type="hidden" name="type"  value="learn">
            <button type="submit" class="delete-btn" onclick="return confirm('Remove this skill?')">&times;</button>
          </form>
        </span>
      <% } %>
    </div>
  </div>

  <!-- SKILL ERROR MESSAGES -->
  <% if("invalidSkill".equals(error)){ %>
    <div class="msg error">Invalid skill selected.</div>
  <% } else if("alreadyExists".equals(error)){ %>
    <div class="msg error">This skill already exists.</div>
  <% } else if("duplicateSkill".equals(error)){ %>
    <div class="msg error">Skill cannot be in both lists.</div>
  <% } %>

  <!-- ADD PROJECT -->
  <div class="card">
    <h3>Add New Project</h3>
    <form action="AddProjects" method="post">
      <input    type="text" name="title"       placeholder="Project Title"       required>
      <textarea             name="description" placeholder="Project Description" required></textarea>
      <input    type="text" name="github"      placeholder="GitHub Link"         required>
      <button type="submit">Add Project</button>
    </form>
  </div>

  <!-- MY PROJECTS -->
  <div class="card">
    <h3>My Projects</h3>
    <%
    try {
      Connection con = DBConnector.getConnection();
      PreparedStatement ps = con.prepareStatement("SELECT * FROM projects WHERE user_id=?");
      ps.setInt(1, userId);
      ResultSet rs = ps.executeQuery();
      while(rs.next()){
    %>
      <div class="project-card">
        <h4><%= rs.getString("project_title") %></h4>
        <p><%= rs.getString("project_description") %></p>
        <a href="<%= rs.getString("project_link") %>" target="_blank">View Project</a>
      </div>
    <% } } catch(Exception e){ e.printStackTrace(); } %>
  </div>

  <% if("invalidLink".equals(error)){ %>
    <div class="msg error">Invalid project link.</div>
  <% } %>

  <!-- CHANGE PASSWORD -->
  <div class="card">
    <h3>Change Password</h3>
    <form action="UpdatePasswordServlet" method="post">
      <input type="password" name="current" placeholder="Current Password" required>
      <input type="password" name="new"     placeholder="New Password (min 8 chars, A-Z, a-z, 0-9, symbol)" required>
      <input type="password" name="confirm" placeholder="Confirm New Password" required>
      <button type="submit">Change Password</button>
    </form>
  </div>

  <!-- PASSWORD MESSAGES -->
  <% if("wrongCurrent".equals(error)){ %>
    <div class="msg error">Current password is incorrect.</div>
  <% } else if("weakPassword".equals(error)){ %>
    <div class="msg error">Password must contain uppercase, lowercase, number and a special character.</div>
  <% } else if("notMatch".equals(error)){ %>
    <div class="msg error">Passwords do not match.</div>
  <% } else if("passwordUpdated".equals(success)){ %>
    <div class="msg success">Password updated successfully.</div>
  <% } %>

</div>
</body>
</html>
