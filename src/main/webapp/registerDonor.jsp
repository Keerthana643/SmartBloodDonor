<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Donor Registration</title>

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

        <h1>Donor Registration</h1>

        <p>Register yourself as a blood donor.</p>

    </section>

    <!-- Registration Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">♥</div>

            <h3>Donor Details</h3>

            <p>Enter your details to register.</p>

            <form action="addDonor" method="post">

                <input type="text" name="name"
                       placeholder="Donor Name" required>

                <input type="text" name="bloodGroup"
                       placeholder="Blood Group" required>

                <input type="text" name="location"
                       placeholder="Location" required>

                <input type="tel" name="contactNumber"
                       placeholder="Contact Number" required>

                <label>Last Donation Date (Optional)</label>

                <input type="date" name="lastDonationDate">

                <button type="submit">
                    Register Donor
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