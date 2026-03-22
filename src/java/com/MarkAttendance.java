/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com;

import dao.AttendanceDAO;
import dao.SessionDAO;
import dao.StudentDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Attendance;
import model.Sessions;
import model.Student;
import model.User;

/**
 *
 * @author Dhruv Rajput
 */
public class MarkAttendance extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet MarkAttendance</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MarkAttendance at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("markAttendence.jsp");
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String msg = "", status = "error";
        PrintWriter out = response.getWriter();
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        String ip = getClientIpAddress(request);

        if (user == null) {
           out.print("{\"status\":\"" + status + "\",\"message\":\"" + "login" + "\"}");
            return;
        }

        String qrData = request.getParameter("qrData");

        if (qrData == null || !qrData.contains("|")) {
            msg = "Invalid QR";
        } else {

            String[] parts = qrData.split("\\|");
            String sessionCode = parts[0];
            long timeStamps = Long.parseLong(parts[1]);

            long currentTime = System.currentTimeMillis();

            if ((currentTime - timeStamps) > 10000) {

                msg = "QR Expired";
            } else {

                StudentDAO sdao = new StudentDAO();
                Student student = sdao.getStudent(user.getUserId());

                SessionDAO session_dao = new SessionDAO();
                Sessions s = session_dao.getSessionObjByCode(sessionCode);

                AttendanceDAO dao = new AttendanceDAO();
                if (dao.checkMark(student.getStudnetId(), s.getSessionId())) {

                    msg = "Attendence already marked";

                } else {

//                    Attendance a = new Attendance();
//                    a.setSessionId(s.getSessionId());
//                    a.setStudentId(student.getStudnetId());
//                    a.setIp(ip);
                     System.out.println(ip);
                    boolean res = dao.markAttendance(s.getSessionId(),student.getStudnetId(),ip);
                    if (res) {
                        msg = "Attendence marked Successfully";
                        status = "success";
                    } else {
                        msg = "Attendence cannot be marked";

                    }

                }

            }

        }

        out.print("{\"status\":\"" + status + "\",\"message\":\"" + msg + "\"}");
        out.flush();
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

    
    
    public String getClientIpAddress(HttpServletRequest request) {
    String ipAddress = request.getHeader("X-Forwarded-For");

    if (ipAddress == null || ipAddress.isEmpty()) {
        ipAddress = request.getHeader("X-Real-IP");
    }

    if (ipAddress == null || ipAddress.isEmpty()) {
        ipAddress = request.getRemoteAddr();
    }

    if (ipAddress != null && ipAddress.contains(",")) {
        ipAddress = ipAddress.split(",")[0].trim();
    }

    return ipAddress;
}

    
}
