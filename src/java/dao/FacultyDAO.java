/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Faculty;
import model.FacultySubject;

import utils.DBConnection;

/**
 *
 * @author Dhruv Rajput
 */
public class FacultyDAO {

    public boolean checkProfileExists(int userId) {

        boolean exists = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM faculty WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                exists = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

    public Faculty getFaculty(int userId) {

        Faculty faculty = null;
        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM faculty WHERE user_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                faculty = new Faculty();
                faculty.setFacultyId(rs.getInt("faculty_id"));
                faculty.setFullName(rs.getString("full_name"));
                faculty.setAbbreviation(rs.getString("abr"));
                faculty.setDeptName(rs.getString("dept_name"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return faculty;

    }

    public boolean insertFaculty(Faculty faculty) {

        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO faculty(user_id, full_name,dept_name,abr) VALUES (?, ?, ?,?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, faculty.getUserId());
            ps.setString(2, faculty.getFullName());
            ps.setString(3, faculty.getDeptName());
            ps.setString(4, faculty.getAbbreviation());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    public List<FacultySubject> getFacultySubjects(int facultyId) {

        List<FacultySubject> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql
                    = "SELECT fs.faculty_subject_id, s.subject_name, s.semester "
                    + "FROM faculty_subjects fs "
                    + "JOIN subjects s ON fs.subject_id = s.subject_id "
                    + "WHERE fs.faculty_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, facultyId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                FacultySubject fs = new FacultySubject();

                fs.setFacultySubjectId(rs.getInt("faculty_subject_id"));
                fs.setSubjectName(rs.getString("subject_name"));
                fs.setSemester(rs.getInt("semester"));

                list.add(fs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}
