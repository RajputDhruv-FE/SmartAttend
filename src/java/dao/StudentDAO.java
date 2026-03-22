/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import utils.DBConnection;
import java.sql.*;
import model.Student;

/**
 *
 * @author Dhruv Rajput
 */
public class StudentDAO {

    public boolean checkProfileExists(int userId) {

        boolean exists = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM students WHERE user_id=?";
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

    public Student getStudent(int userId) {

        Student student = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM students WHERE user_id = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                student = new Student();

                student.setUserId(rs.getInt("user_id"));
                student.setStudnetId(rs.getInt("student_id")); 
                student.setFullName(rs.getString("full_name"));
                student.setRollNo(rs.getString("roll_number"));
                student.setEnrollmentNo(rs.getString("enrollment_number"));
                student.setDeptName(rs.getString("dept_name"));
                student.setSem(rs.getInt("semester"));
                student.setSection(rs.getString("section"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return student;
    }

    public boolean insertStudent(Student student) {

        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO students(user_id, full_name, roll_number,enrollment_number ,dept_name, semester, section) VALUES (?, ?, ?,?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, student.getUserId());
            ps.setString(2, student.getFullName());
            ps.setString(3, student.getRollNo());
            ps.setString(4, student.getEnrollmentNo());
            ps.setString(5, student.getDeptName());
            ps.setInt(6, student.getSem());
            ps.setString(7, student.getSection());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

}
