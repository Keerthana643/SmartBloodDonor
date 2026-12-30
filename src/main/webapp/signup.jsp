<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Sign Up - Smart Blood Donor</title>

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
            <a href="login.jsp">Login</a>
        </div>

    </nav>

    <!-- Page Header -->
    <section class="results-header">
        <h1>Create Account</h1>
        <p>Join the Smart Blood Donor network.</p>
    </section>

    <!-- Sign Up Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">♥</div>

            <h3>Sign Up</h3>
            <p>Enter your details to create an account.</p>

            <form action="signup" method="post">

                <input type="text" name="name"
                       placeholder="Full Name"
                       autocomplete="name" required>

                <input type="email" name="email"
                       placeholder="Email Address"
                       autocomplete="email" required>

                <input type="password" name="password"
                       placeholder="Password"
                       autocomplete="new-password"
                       minlength="8" required>

                <button type="submit">
                    Create Account
                </button>

            </form>

            <p style="margin-top: 18px;">
                Already have an account?
                <a href="login.jsp">Login here</a>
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