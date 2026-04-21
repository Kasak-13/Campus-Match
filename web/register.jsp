<%@ page contentType="text/html;charset=UTF-8" %>
<%
String error = request.getParameter("error");
if ("domain".equals(error)) {
%>
<p style="color:red;">Only Medicaps email allowed!</p>
<%
} else if ("failed".equals(error)) {
%>
<p style="color:red;">Registration failed. Try again.</p>
<%
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Register | Campus Match</title>
    <link rel="stylesheet" href="register.css">
</head>
<body>

<!-- HEADER -->
<header>
    <div class="header-container">
        <div class="logo">Campus Match</div>
        <nav>
            <a href="home.html">Home</a>
            <a href="login.jsp">Login</a>
        </nav>
    </div>
</header>

<!-- FORM CARD -->
<div class="container">
    <div class="card">

        <h2>Create Account</h2>
        <p class="subtitle">Connect with students based on academics & skills.</p>

        <form action="RegistrationChecker" method="post">

            <!-- FULL WIDTH -->
            <input type="text" name="name" placeholder="Full Name" required>

            <!-- TWO COLUMN -->
            <div class="row">
               <input type="email" name="email" 
       placeholder="Enter Medicaps Email"
       pattern=".+@medicaps\.ac\.in" 
       title="Use Medicaps email only"
       required>
                <input type="password" name="password" placeholder="Password" required>
            </div>

            <!-- FULL -->
            <input type="text" name="enrollment_no" placeholder="Enrollment / Roll Number" required>

            <!-- TWO COLUMN -->
            <div class="row">
                <select name="department" required>
                    <option value="">Department</option>
                    <option value="B.Tech">B.Tech</option>
                    <option value="M.Tech">M.Tech</option>
                    <option value="BCA">BCA</option>
                    <option value="MCA">MCA</option>
                </select>

                <select name="branch">
                    <option value="">Branch (Optional)</option>
                    <option value="CSE">CSE</option>
                    <option value="IT">IT</option>
                    <option value="ECE">ECE</option>
                    <option value="ME">ME</option>
                    <option value="Civil">Civil</option>
                </select>
            </div>

            <!-- TWO COLUMN -->
            <div class="row">
                <select name="year" required>
                    <option value="">Year</option>
                    <option value="1">1st Year</option>
                    <option value="2">2nd Year</option>
                    <option value="3">3rd Year</option>
                    <option value="4">4th Year</option>
                </select>

                <select name="gender" required>
                    
                    <option value="">Gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <!--<option value="Other">Other</option>-->
                </select>
            </div>

            <!-- BUTTON -->
            <button type="submit">Register</button>

            <p class="login-link">
                Already have an account? <a href="login.jsp">Login</a>
            </p>

        </form>
    </div>
</div>

</body>
</html>