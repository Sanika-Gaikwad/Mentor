package com.mentornotify.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.mentornotify.entity.Attendance;

public class AttendanceRowMapper implements RowMapper<Attendance> {

    @Override
    public Attendance mapRow(ResultSet rs, int rowNum) throws SQLException {

        Attendance a = new Attendance();

        a.setAttendanceId(rs.getInt("attendance_id"));
        a.setStudentId(rs.getInt("student_id"));

        a.setMentorId(rs.getInt("mentor_id"));
        a.setAttDate(rs.getDate("att_date"));
        a.setStatus(rs.getString("status"));

        return a;
    }
}