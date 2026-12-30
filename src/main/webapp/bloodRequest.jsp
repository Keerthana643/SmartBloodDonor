<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Blood Request</title>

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

        <h1>Blood Request</h1>

        <p>Submit a blood request for a patient.</p>

    </section>

    <!-- Blood Request Form -->
    <section class="results-container">

        <div class="service-card">

            <div class="card-icon">✚</div>

            <h3>Patient Details</h3>

            <p>Enter the required blood request details.</p>

            <form action="addRequest" method="post">

                <input type="text" name="patientName"
                       placeholder="Patient Name" required>

                <input type="text" name="bloodGroup"
                       placeholder="Blood Group" required>

                <input type="text" name="location"
                       placeholder="Location" required>

                <input type="number" name="unitsRequired"
                       placeholder="Units Required"
                       min="1" required>

                <button type="submit">
                    Submit Request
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