<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <title>View All Profiles</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 30px;
            background-color: #f4f4f4;
        }

        h1 {
            text-align: center;
            color: #333;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background-color: white;
        }

        th, td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #333;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: blue;
        }
    </style>
</head>

<body>

    <h1>All Student Profiles</h1>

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
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                String sql = "SELECT * FROM Profile";

                con = DBConnection.getConnection();

                if (con == null) {
                    throw new SQLException("Database connection failed.");
                }

                ps = con.prepareStatement(sql);
                rs = ps.executeQuery();

                boolean found = false;

                while (rs.next()) {
                    found = true;
        %>

        <tr>
            <td><%= rs.getString("studentID") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("programme") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("hobbies") %></td>
            <td><%= rs.getString("introduction") %></td>
        </tr>

        <%
                }

                if (!found) {
        %>

        <tr>
            <td colspan="6">No student profiles found.</td>
        </tr>

        <%
                }

            } catch (Exception e) {
        %>

        <tr>
            <td colspan="6">
                Error: <%= e.getMessage() %>
            </td>
        </tr>

        <%
                e.printStackTrace();

            } finally {
                try {
                    if (rs != null) rs.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }

                try {
                    if (ps != null) ps.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }

                try {
                    if (con != null) con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        %>

    </table>

    <a href="index.html">Back to Profile Form</a>

</body>
</html>
