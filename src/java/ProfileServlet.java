package com.mycompany.personalprofileapp;

import model.ProfileBean;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Receive information from HTML form
        String name = request.getParameter("name");
        String studentID = request.getParameter("studentID");
        String programme = request.getParameter("programme");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        // Create ProfileBean object
        ProfileBean profile = new ProfileBean();

        profile.setName(name);
        profile.setStudentID(studentID);
        profile.setProgramme(programme);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);

        String sql = "INSERT INTO Profile "
                + "(studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            if (con == null) {
                throw new SQLException(
                        "Database connection returned null. Check DBConnection.java."
                );
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, studentID);
                ps.setString(2, name);
                ps.setString(3, programme);
                ps.setString(4, email);
                ps.setString(5, hobbies);
                ps.setString(6, introduction);

                int result = ps.executeUpdate();

                if (result > 0) {
                    request.setAttribute("profile", profile);
                    request.setAttribute("successMessage",
                            "Profile saved successfully!");
                } else {
                    request.setAttribute("errorMessage",
                            "Profile was not saved.");
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();

            request.setAttribute("errorMessage",
                    "Unable to save profile: " + e.getMessage());
        }

        request.getRequestDispatcher("/profile.jsp")
                .forward(request, response);
    }
}


