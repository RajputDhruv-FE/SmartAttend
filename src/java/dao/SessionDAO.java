/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import jakarta.servlet.http.HttpSession;
import utils.DBConnection;
import java.sql.*;
import model.Sessions;
import model.Subject;

import model.User;

/**
 *
 * @author Dhruv Rajput
 */
//public class SessionDAO {
//
//    public String createSession(Sessions session) {
//
//        String generatedCode = null;
//
//        try (Connection con = DBConnection.getConnection()) {
//
//            String sql = "INSERT INTO SESSIONS (subject,faculty_id,topic,session_code) values(?,?,?,?)";
//
//            PreparedStatement ps = con.prepareStatement(sql);
//
//            ps.setString(1, session.getSubject());
//            ps.setInt(2, 1);
//            ps.setString(3, session.getTopic());
//            ps.setString(4, session.getSessionCode());
//
//            int rows = ps.executeUpdate();
//
//            if (rows > 0) {
//                generatedCode = session.getSessionCode();
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        return generatedCode;
//
//    }
//    
//    public Sessions getSessionObjByCode(String code){
//        
//        Sessions session = null;
//        
//        try (Connection con = DBConnection.getConnection()) {
//
//            String sql = "SELECT * FROM sessions WHERE session_code = ?";
//            PreparedStatement ps = con.prepareStatement(sql);
//            ps.setString(1, code);
//
//            ResultSet rs = ps.executeQuery();
//
//            if (rs.next()) {
//
//                    session = new Sessions();
//                    session.setSessionId(rs.getInt("session_id"));
//                    session.setFacultyId(rs.getInt("faculty_id"));
//                    session.setSessionCode(rs.getString("session_code"));
//                    session.setSubject(rs.getString("subject"));
//                    session.setTopic(rs.getString("topic"));
//                    
//              
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//        
//        return session;
//        
//    }
//    
//
//
//}
public class SessionDAO {

    public String createSession(Sessions s) {

        String code = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "INSERT INTO sessions(faculty_subject_id,topic,session_code) VALUES(?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, s.getFacultySubjectId());
            ps.setString(2, s.getTopic());
            ps.setString(3, s.getSessionCode());

            int rows = ps.executeUpdate();

            if (rows > 0) {
                code = s.getSessionCode();
            }

        } catch (Exception e) {

            e.printStackTrace();

        }

        return code;
    }

    public Sessions getSessionObjByCode(String code) {

        Sessions session = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql = "SELECT * FROM sessions WHERE session_code = ?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, code);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                session = new Sessions();
                session.setSessionId(rs.getInt("session_id"));
                session.setFacultySubjectId(rs.getInt("faculty_subject_id"));
                session.setSessionCode(rs.getString("session_code"));
                session.setTopic(rs.getString("topic"));

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return session;

    }

    public Subject getDeptAndSem(int facultySubjectId) {

        Subject info = null;

        try (Connection con = DBConnection.getConnection()) {

            String sql
                    = "SELECT s.dept_name, s.semester "
                    + "FROM subjects s "
                    + "JOIN faculty_subjects fs ON s.subject_id = fs.subject_id "
                    + "WHERE fs.faculty_subject_id = ?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, facultySubjectId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                info = new Subject();

                info.setDeptName(rs.getString("dept_name"));
                info.setSem(rs.getInt("semester"));

            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return info;
    }

}
