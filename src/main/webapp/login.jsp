<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Login - Smart Blood Donor</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <!-- Navigation Bar -->
    <nav class="navbar">

        <div class="logo">
            <span class="logo-icon">♥</span>
            Smart Blood Donor
        </div>

        <div class="nav-links">
            <a href="index.html">Home</a>
            <a href="index.html#services">Services</a>
            <a href="signup.jsp">Sign Up</a>
        </div>

    </nav>

    <!-- Page Header -->
    <section class="results-header">
        <h1>Login</h1>
        <p>Welcome back to Smart Blood Donor.</p>
    </section>

    <!-- Login Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">♥</div>

            <h3>Account Login</h3>
            <p>Enter your email and password to continue.</p>

            <form action="login" method="post">

                <input type="email" name="email"
                       placeholder="Email Address"
                       autocomplete="username" required>

                <input type="password" name="password"
                       placeholder="Password"
                       autocomplete="current-password" required>

                <button type="submit">
                    Login
                </button>

            </form>

            <p style="margin-top: 18px;">
                New user?
                <a href="signup.jsp">Create an account</a>
            </p>

        </div>

        <a href="index.html" class="back-btn">
            ← Back to Home
        </a>

    </section>

    <!-- Footer -->
    <footer>
        <h3>Smart Blood Donor</h3>
        <p>Connecting Donors. Supporting Lives.</p>
    </footer>

</body>
</html>