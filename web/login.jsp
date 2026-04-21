<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Campus Match</title>
    <link rel="stylesheet" href="style3.css">
</head>
<body>


<header>
    <div class="container header">
        <div class="logo">Campus Match</div>
        <nav>
            <a href="home.html">Home</a>
            <a href="register.jsp">Register</a>
        </nav>
    </div>
</header>


<div class="login-wrapper">
    <div class="login-card">

        <h2>Welcome Back</h2>
        <p class="subtitle">Login to continue</p>

        <form action="LoginChecker" method="post">

            <input type="email"
                   name="email"
                   placeholder="Email Address"
                   required>

            <input type="password"
                   name="password"
                   placeholder="Password"
                   required>

            <button type="submit">Login</button>
        </form>

        <p class="login-footer">
            Don?t have an account?
            <a href="register.jsp">Register</a>
        </p>

    </div>
</div>

</body>
</html>
