<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login | Campus Match</title>
    <link rel="stylesheet" href="login.css">
    <script src="https://accounts.google.com/gsi/client" async defer></script>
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
        <br><br>
        <!-- GOOGLE LOGIN -->
<div id="g_id_onload"
     data-client_id="36125335186-79t57iu1fldsnqdchsea7nmk2duv255q.apps.googleusercontent.com"
     data-callback="handleCredentialResponse">
</div>

<div class="g_id_signin"></div>

<script>
function handleCredentialResponse(response) {
    const data = parseJwt(response.credential);
    const email = data.email;

    if (!email.endsWith("@medicaps.ac.in")) {
        alert("Only Medicaps email allowed!");
        return;
    }

    window.location.href = "Google_Login?email=" + email;
}

function parseJwt(token) {
    var base64Url = token.split('.')[1];
    var base64 = base64Url.replace(/-/g, '+').replace(/_/g, '/');
    return JSON.parse(atob(base64));
}
</script>

        <p class="login-footer">
            Don?t have an account?
            <a href="register.jsp">Register</a>
        </p>

    </div>
</div>

</body>
</html>
