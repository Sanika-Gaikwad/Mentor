package com.mentornotify.entity;

import java.sql.Date;

public class Attendance {

    private int attendanceId;
    private int studentId;
    private String studentName;
    private int mentorId;
    private Date attDate;
    private String status;

    // getters setters

    public int getAttendanceId() {
        return attendanceId;
    }

    public void setAttendanceId(int attendanceId) {
        this.attendanceId = attendanceId;
    }

    public int getStudentId() {
        return studentId;
    }

    public void setStudentId(int studentId) {
        this.studentId = studentId;
    }
    
    public String getStudentName() {          // <-- ADD THIS
        return studentName;
    }

    public void setStudentName(String studentName) {  // <-- ADD THIS
        this.studentName = studentName;
    }

    public int getMentorId() {
        return mentorId;
    }

    public void setMentorId(int mentorId) {
        this.mentorId = mentorId;
    }

    public Date getAttDate() {
        return attDate;
    }

    public void setAttDate(Date attDate) {
        this.attDate = attDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
}