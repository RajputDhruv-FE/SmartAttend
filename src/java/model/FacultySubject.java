/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Dhruv Rajput
 */
public class FacultySubject {
    private int facultySubjectId;
    private String subjectName;
    private int semester;

    public int getFacultySubjectId() {
        return facultySubjectId;
    }

    public void setFacultySubjectId(int facultySubjectId) {
        this.facultySubjectId = facultySubjectId;
    }

    public String getSubjectName() {
        return subjectName;
    }

    public void setSubjectName(String subjectName) {
        this.subjectName = subjectName;
    }

    public int getSemester() {
        return semester;
    }

    public void setSemester(int semester) {
        this.semester = semester;
    }
    
}
