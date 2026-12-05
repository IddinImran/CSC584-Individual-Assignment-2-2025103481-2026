package com.mycompany.personalprofileapp;

import model.ProfileBean;
import util.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SearchServlet")
public class SearchServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String keyword = request.getParameter("keyword");

        ArrayList<ProfileBean> profiles =
                new ArrayList<ProfileBean>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            if (keyword == null || keyword.trim().isEmpty()) {
                request.setAttribute("errorMessage",
                        "Please enter a Student ID or Name.");
            } else {

                String sql = "SELECT * FROM Profile "
                           + "WHERE studentID LIKE ? OR name LIKE ?";

                con = DBConnection.getConnection();

                if (con == null) {
                    throw new SQLException("Database connection failed.");
                }

                ps = con.prepareStatement(sql);

                String searchValue = "%" + keyword.trim() + "%";

                ps.setString(1, searchValue);
                ps.setString(2, searchValue);

                rs = ps.executeQuery();

                while (rs.next()) {

                    ProfileBean profile = new ProfileBean();

                    profile.setStudentID(rs.getString("studentID"));
                    profile.setName(rs.getString("name"));
                    profile.setProgramme(rs.getString("programme"));
                    profile.setEmail(rs.getString("email"));
                    profile.setHobbies(rs.getString("hobbies"));
                    profile.setIntroduction(rs.getString("introduction"));

                    profiles.add(profile);
                }

                if (profiles.isEmpty()) {
                    request.setAttribute("errorMessage",
                            "No matching student profiles found.");
                }
            }

            request.setAttribute("profiles", profiles);
            request.setAttribute("keyword", keyword);

        } catch (Exception e) {
            e.printStackTrace();

            request.setAttribute("errorMessage",
                    "Search failed: " + e.getMessage());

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

        request.getRequestDispatcher("/searchResults.jsp")
               .forward(request, response);
    }
}

