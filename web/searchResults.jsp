<%@ page import="java.util.ArrayList" %>
<%@ page import="model.ProfileBean" %>

<!DOCTYPE html>
<html>
<head>
    <title>Search Results</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #eef2f7;
            margin: 30px;
        }

        .container {
            max-width: 1100px;
            margin: auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        h1 {
            text-align: center;
            color: #263b5e;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #263b5e;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .message {
            text-align: center;
            color: #c0392b;
            margin-top: 20px;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            color: blue;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Student Profile Search Results</h1>

    <p>
        Search keyword:
        <strong><%= request.getAttribute("keyword") == null
            ? "" : request.getAttribute("keyword") %></strong>
    </p>

    <%
        String errorMessage =
            (String) request.getAttribute("errorMessage");

        ArrayList<ProfileBean> profiles =
            (ArrayList<ProfileBean>) request.getAttribute("profiles");

        if (errorMessage != null) {
    %>

        <p class="message"><%= errorMessage %></p>

    <%
        } else if (profiles != null && !profiles.isEmpty()) {
    %>

        <table>
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Programme</th>
                <th>Email</th>
                <th>Hobbies</th>
                <th>Introduction</th>
            </tr>

            <%
                for (ProfileBean profile : profiles) {
            %>

            <tr>
                <td><%= profile.getStudentID() %></td>
                <td><%= profile.getName() %></td>
                <td><%= profile.getProgramme() %></td>
                <td><%= profile.getEmail() %></td>
                <td><%= profile.getHobbies() %></td>
                <td><%= profile.getIntroduction() %></td>
            </tr>

            <%
                }
            %>

        </table>

    <%
        }
    %>

    <a href="index.html">Back to Registration</a>
    <br>
    <a href="viewProfile.jsp">View All Student Profiles</a>

</div>

</body>
</html>
