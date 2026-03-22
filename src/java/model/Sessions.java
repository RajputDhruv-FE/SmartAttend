package model;

public class Sessions {

    private int sessionId;
    private int facultySubjectId;
    private String topic;
    private String sessionCode;

    public int getSessionId() {
        return sessionId;
    }

    public void setSessionId(int sessionId) {
        this.sessionId = sessionId;
    }

    public int getFacultySubjectId() {
        return facultySubjectId;
    }

    public void setFacultySubjectId(int facultySubjectId) {
        this.facultySubjectId = facultySubjectId;
    }

    public String getTopic() {
        return topic;
    }

    public void setTopic(String topic) {
        this.topic = topic;
    }

    public String getSessionCode() {
        return sessionCode;
    }

    public void setSessionCode(String sessionCode) {
        this.sessionCode = sessionCode;
    }
}