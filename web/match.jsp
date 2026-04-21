<%@ page import="java.util.*" %>
<%@ page import="dao.MatchDAO" %>
<%@ page import="dto.UserDTO" %>
<%@ page import="java.sql.*" %>
<%@ page import="db.DBConnector" %>

<%
Integer userId = (Integer) session.getAttribute("userId");

if(userId == null){
    response.sendRedirect("login.jsp");
    return;
}

List<UserDTO> matches = MatchDAO.getMatches(userId);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Matches | Campus Match</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,700&family=DM+Sans:wght@400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="match.css">
</head>
<body>

<div class="container">

    <h2 class="heading">Your Matches ?</h2>

<%
if(matches.isEmpty()){
%>
    <div class="no-match">
        No matches found yet
    </div>
<%
} else {
    for(UserDTO u : matches){

        // ? Fetch matching skills
        Connection con = DBConnector.getConnection();

        PreparedStatement ps = con.prepareStatement(
            "SELECT DISTINCT s1.skill_name FROM skills s1 " +
            "WHERE s1.user_id=? AND s1.skill_type='have' " +
            "AND s1.skill_name IN (SELECT skill_name FROM skills WHERE user_id=? AND skill_type='learn')"
        );

        ps.setInt(1, u.getUserId());
        ps.setInt(2, userId);

        ResultSet rs = ps.executeQuery();

        List<String> matchedSkills = new ArrayList<>();

        while(rs.next()){
            matchedSkills.add(rs.getString("skill_name"));
        }
%>

    <div class="match-card">

        <!-- LEFT -->
        <div class="left">

            <img src="https://ui-avatars.com/api/?name=<%= u.getName() %>&background=a6163a&color=fff"
                 class="avatar">

            <div class="user-info">
                <h3><%= u.getName() %></h3>
                <p><%= u.getEmail() %></p>

                <p class="match-skill">
                    Matched on:
                    <%
                    for(String s : matchedSkills){
                    %>
                        <span class="skill"><%= s %></span>
                    <%
                    }
                    %>
                </p>
            </div>

        </div>

        <!-- RIGHT BUTTONS -->
        <div class="actions">

            <a href="viewProfile.jsp?id=<%= u.getUserId() %>" class="btn view">
                View
            </a>

            <a href="SendRequestServlet?id=<%= u.getUserId() %>" class="btn connect">
                Connect
            </a>

            <button class="btn more">More</button>

        </div>

    </div>

<%
    }
}
%>

</div>
<%
String error = request.getParameter("error");
String success = request.getParameter("success");

%>
<div id = "toast" class="toast"></div>
<script id="kz9x3n">
    const toast = document.getElementById("toast");

    <% if("requestSent".equals(success)) { %>
        showToast("Connection request sent ?", "success");
    <% } else if("alreadySent".equals(error)) { %>
        showToast("Request already sent ??", "error");
    <% } %>

    function showToast(message, type){
        toast.innerText = message;
        toast.className = "toast show " + type;

        setTimeout(() => {
            toast.className = "toast";
        }, 3000);
    }
</script>
</body>
</html>