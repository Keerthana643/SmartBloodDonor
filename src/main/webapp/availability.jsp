<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Update Availability</title>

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

        <h1>Update Availability</h1>

        <p>Update your current donation availability.</p>

    </section>

    <!-- Availability Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">✓</div>

            <h3>Donor Availability</h3>

            <p>Enter your registered donor details.</p>

            <form action="updateAvailability" method="post">

                <input type="number" name="donorId"
                       placeholder="Donor ID"
                       min="1" required>

                <input type="tel" name="contactNumber"
                       placeholder="Registered Contact Number"
                       required>

                <select name="status" required>

                    <option value="" disabled selected>
                        Select Availability
                    </option>

                    <option value="Available">
                        Available
                    </option>

                    <option value="Not Available">
                        Not Available
                    </option>

                </select>

                <button type="submit">
                    Update Availability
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