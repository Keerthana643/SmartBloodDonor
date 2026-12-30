<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Dashboard - Smart Blood Donor</title>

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
            <a href="dashboard.jsp">Dashboard</a>
            <a href="logout">Logout</a>
        </div>

    </nav>

    <!-- Dashboard Header -->
    <section class="results-header">

        <h1>Dashboard</h1>

        <h2>Welcome, <%= session.getAttribute("user") %></h2>

        <p>Welcome to the Smart Blood Donor Dashboard.</p>

    </section>

    <!-- Dashboard Services -->
    <section class="services">

        <div class="section-heading">
            <h2>Available Services</h2>
            <p>Choose a service to continue.</p>
        </div>

        <div class="card-container">

            <!-- Donor Registration -->
            <div class="service-card">

                <div class="card-icon">♥</div>

                <h3>Donor Registration</h3>

                <p>Register yourself as a blood donor.</p>

                <a href="registerDonor.jsp"
                   class="service-btn">
                    Register Donor →
                </a>

            </div>

            <!-- Blood Request -->
            <div class="service-card">

                <div class="card-icon">✚</div>

                <h3>Blood Request</h3>

                <p>Submit a blood request for a patient.</p>

                <a href="bloodRequest.jsp"
                   class="service-btn">
                    Request Blood →
                </a>

            </div>

            <!-- Find Donors -->
            <div class="service-card">

                <div class="card-icon">⌕</div>

                <h3>Find Matching Donors</h3>

                <p>Search for available blood donors.</p>

                <a href="findDonors.jsp"
                   class="service-btn">
                    Find Donors →
                </a>

            </div>

            <!-- Update Availability -->
            <div class="service-card">

                <div class="card-icon">✓</div>

                <h3>Update Availability</h3>

                <p>Update your donation availability.</p>

                <a href="availability.jsp"
                   class="service-btn">
                    Update Status →
                </a>

            </div>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        <h3>Smart Blood Donor</h3>
        <p>Connecting Donors. Supporting Lives.</p>
    </footer>

</body>
</html>