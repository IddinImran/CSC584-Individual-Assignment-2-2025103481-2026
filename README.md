# Student Profile Management System

## Project Overview

The Student Profile Management System is a Java web application developed for CSC584 Enterprise Programming. It allows students to register their personal information, save their profiles into a database, and view or search for registered student profiles.

## Technologies Used

- Java
- Java Servlet
- JavaServer Pages (JSP)
- JavaBean
- JDBC
- Apache Derby Database
- HTML and CSS
- NetBeans IDE 8.2
- GlassFish Server 4.1.1

## Main Features

1. Student Profile Registration
2. Save Student Information into Derby Database
3. View All Student Profiles
4. Search Profiles by Student ID
5. Search Profiles by Student Name

## Database Information

Database Name: StudentProfileDB

Table Name: Profile

Table Attributes:
- studentID
- name
- programme
- email
- hobbies
- introduction

The SQL table creation script is provided in `database.sql`.

## Project Structure

- `ProfileBean.java` – Stores student profile information.
- `ProfileServlet.java` – Handles profile registration and database insertion.
- `SearchServlet.java` – Handles student profile searches.
- `DBConnection.java` – Manages the database connection.
- `index.html` – Student registration and search page.
- `profile.jsp` – Displays profile submission results.
- `viewProfile.jsp` – Displays all registered profiles.
- `searchResults.jsp` – Displays search results.

## How to Run the Project

1. Open NetBeans IDE 8.2.
2. Open the PersonalProfileApp project.
3. Start the GlassFish Server.
4. Ensure the StudentProfileDB database is available in Java DB.
5. Clean and Build the project.
6. Run the project.
7. Open the application in a web browser.

## Developer

CSC584 Enterprise Programming Assignment 2.

Muhammad Iddin Imran Bin Mohd Izzuddin (2025103481)
