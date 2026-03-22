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
import model.Attendance;
import model.AttendanceRecord;
import model.SubjectAttendance;
import utils.DBConnection;

/**
 *
 * @author Dhruv Rajput
 */
public class AttendanceDAO {

    public boolean markAttendance(int sessionId, int studentId, String ip) {

        boolean status = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "UPDATE attendance SET status='PRESENT',ip_address=?,marked_at=NOW() WHERE session_id=? AND student_id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, ip);
            ps.setInt(2, sessionId);
            ps.setInt(3, studentId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                status = true;
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return status;
    }

    public boolean checkMark(int studentId, int SessionId) {

        boolean res = false;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "select * from attendance where session_id = ? and student_id =? and status='PRESENT'";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, SessionId);
            ps.setInt(2, studentId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                res = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return res;
    }

    public List<AttendanceRecord> getStudentAttendanceRecords(int studentId) {

        List<AttendanceRecord> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT s.subject, s.topic, s.created_at, a.marked_at "
                    + "FROM attendance a "
                    + "JOIN sessions s ON a.session_id = s.session_id "
                    + "WHERE a.student_id = ? "
                    + "ORDER BY s.created_at DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                AttendanceRecord record = new AttendanceRecord();

                record.setSubject(rs.getString("subject"));
                record.setTopic(rs.getString("topic"));
                record.setSessionTime(rs.getTimestamp("created_at"));
                record.setSessionTime(rs.getTimestamp("marked_at"));

                list.add(record);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public void populateAttendance(int sessionId, String dept, int semester) {

        try (Connection con = DBConnection.getConnection()) {

            String sql
                    = "INSERT INTO attendance(session_id, student_id) "
                    + "SELECT ?, student_id FROM students "
                    + "WHERE dept_name=? AND semester=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, sessionId);
            ps.setString(2, dept);
            ps.setInt(3, semester);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

    public List<SubjectAttendance> getSubjectWiseAttendance(int studentId) {

        List<SubjectAttendance> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {

            String sql
                    = "SELECT sub.subject_name,"
                    + "COUNT(a.session_id) AS total_lectures,"
                    + "SUM(CASE WHEN a.status='PRESENT' THEN 1 ELSE 0 END) AS present_count,"
                    + "ROUND(SUM(CASE WHEN a.status='PRESENT' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.session_id),2) AS percentage "
                    + "FROM attendance a "
                    + "JOIN sessions s ON a.session_id=s.session_id "
                    + "JOIN faculty_subjects fs ON s.faculty_subject_id=fs.faculty_subject_id "
                    + "JOIN subjects sub ON fs.subject_id=sub.subject_id "
                    + "WHERE a.student_id=? "
                    + "GROUP BY sub.subject_name";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, studentId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                SubjectAttendance sa = new SubjectAttendance();

                sa.setSubjectName(rs.getString("subject_name"));
                sa.setTotalLectures(rs.getInt("total_lectures"));
                sa.setPresentCount(rs.getInt("present_count"));
                sa.setPercentage(rs.getDouble("percentage"));

                list.add(sa);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}
