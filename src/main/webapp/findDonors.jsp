<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Find Matching Donors</title>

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

        <h1>Find Matching Donors</h1>

        <p>Find available donors based on blood group and location.</p>

    </section>

    <!-- Search Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">⌕</div>

            <h3>Search Donors</h3>

            <p>Enter the required blood group and location.</p>

            <form action="matchDonors" method="post">

                <input type="text" name="bloodGroup"
                       placeholder="Blood Group" required>

                <input type="text" name="location"
                       placeholder="Location" required>

                <button type="submit">
                    Find Donors
                </button>

            </form>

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