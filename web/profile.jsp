<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eef2f7;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #263b5e;
        }

        .success {
            text-align: center;
            color: green;
            font-weight: bold;
        }

        .profile-info {
            background: #f5f7fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
        }

        .profile-info p {
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }

        .button {
            display: block;
            text-align: center;
            background: #263b5e;
            color: white;
            padding: 12px;
            margin-top: 20px;
            text-decoration: none;
            border-radius: 6px;
        }

        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>

<body>
<div class="container">

    <c:choose>
        <c:when test="${not empty successMessage}">

            <h1>Profile Saved Successfully!</h1>

            <p class="success">
                <c:out value="${successMessage}" />
            </p>

            <div class="profile-info">

                <h3>Student Information</h3>

                <p><strong>Student ID:</strong>
                    <c:out value="${profile.studentID}" /></p>

                <p><strong>Full Name:</strong>
                    <c:out value="${profile.name}" /></p>

                <p><strong>Programme:</strong>
                    <c:out value="${profile.programme}" /></p>

                <p><strong>Email:</strong>
                    <c:out value="${profile.email}" /></p>

                <p><strong>Hobbies:</strong>
                    <c:out value="${profile.hobbies}" /></p>

                <p><strong>Introduction:</strong>
                    <c:out value="${profile.introduction}" /></p>

            </div>

        </c:when>

        <c:otherwise>

            <h1>Profile Could Not Be Saved</h1>

            <p class="error">
                <c:out value="${errorMessage}" />
            </p>

        </c:otherwise>
    </c:choose>

    <a href="index.html" class="button">
        Back to Registration
    </a>

</div>
</body>
</html>
