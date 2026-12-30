<%@ page import="java.util.List" %>
<%@ page import="com.blooddonor.model.Donor" %>

<!DOCTYPE html>
<html>
<head>
    <title>Matching Donors</title>
    <meta charset="UTF-8">
</head>

<body>

    <h1>Matching Blood Donors</h1>

    <%
        List<Donor> donors = (List<Donor>)
                request.getAttribute("matchedDonors");

        if (donors == null || donors.isEmpty()) {
    %>

        <h3>No matching donors available.</h3>

    <%
        } else {
    %>

    <table border="1" cellpadding="10">

        <tr>
            <th>Name</th>
            <th>Blood Group</th>
            <th>Location</th>
            <th>Contact Number</th>
            <th>Availability</th>
        </tr>

        <%
            for (Donor d : donors) {
        %>

        <tr>
            <td><%= d.name %></td>
            <td><%= d.bloodGroup %></td>
            <td><%= d.location %></td>
            <td><%= d.contactNumber %></td>
            <td><%= d.availability %></td>
        </tr>

        <%
            }
        %>

    </table>

    <%
        }
    %>

    <br>

    <a href="index.html">Back to Home</a>

</body>
</html>