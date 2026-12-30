<%@ page import="java.util.List" %>
<%@ page import="com.blooddonor.model.Donor" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Matching Donors</title>

    <link rel="stylesheet" href="css/style.css">
</head>

<body>

    <nav class="navbar">
        <div class="logo">
            <span class="logo-icon">♥</span>
            Smart Blood Donor
        </div>

        <div class="nav-links">
            <a href="index.html">Home</a>
        </div>
    </nav>

    <section class="results-header">
        <h1>Matching Blood Donors</h1>
        <p>Available donors matching your blood group and location.</p>
    </section>

    <main class="results-container">

        <%
            List<Donor> donors = (List<Donor>)
                    request.getAttribute("matchedDonors");

            if (donors == null || donors.isEmpty()) {
        %>

            <div class="empty-state">
                <h2>No Matching Donors</h2>
                <p>Try another blood group or location.</p>
            </div>

        <%
            } else {
        %>

            <div class="table-wrapper">

                <table class="donor-table">

                    <thead>
                        <tr>
                            <th>Name</th>
                            <th>Blood Group</th>
                            <th>Location</th>
                            <th>Contact Number</th>
                            <th>Availability</th>
                        </tr>
                    </thead>

                    <tbody>
                        <%
                            for (Donor d : donors) {
                        %>

                        <tr>
                            <td><%= d.name %></td>

                            <td>
                                <span class="blood-badge">
                                    <%= d.bloodGroup %>
                                </span>
                            </td>

                            <td><%= d.location %></td>
                            <td><%= d.contactNumber %></td>
                            <td><%= d.availability %></td>
                        </tr>

                        <%
                            }
                        %>
                    </tbody>

                </table>

            </div>

        <%
            }
        %>

        <a href="index.html" class="back-btn">
            ← Back to Home
        </a>

    </main>

    <footer>
        <h3>Smart Blood Donor</h3>
        <p>Connecting Donors. Supporting Lives.</p>
    </footer>

</body>
</html>