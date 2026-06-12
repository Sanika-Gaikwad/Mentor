package com.mentornotify.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;
import com.mentornotify.mapper.AttendanceRowMapper;
import com.mentornotify.entity.Attendance;

@Component
public class AttendanceDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ===== MARK ATTENDANCE =====
    public void markAttendance(Attendance a) {

        Object[] args = {
                a.getStudentId(),
                a.getMentorId(),
                a.getAttDate(),
                a.getStatus()
        };

        jdbcTemplate.update(
            "INSERT INTO attendance(student_id, mentor_id, att_date, status) VALUES (?, ?, ?, ?)",
            args
        );
    }
    
    // ===== All Students Attendance =====
    public List<Attendance> getAllAttendance() {
        String sql = "SELECT * FROM attendance ORDER BY att_date DESC";
        return jdbcTemplate.query(sql, new AttendanceRowMapper());
    }
    
 // ===== Student Wise Attendance =====
    public List<Attendance> getAttendanceByStudent(Integer studentId) {
        String sql = "SELECT * FROM attendance WHERE student_id=? ORDER BY att_date DESC";
        return jdbcTemplate.query(sql, new AttendanceRowMapper(), studentId);
    }
    
 // Total attendance today
    public int getTodayAttendanceCount(String status) {
        String sql = "SELECT COUNT(*) FROM attendance WHERE att_date = CURDATE() AND status=?";
        return jdbcTemplate.queryForObject(sql, new Object[]{status}, Integer.class);
    }

    // Attendance for a student
    public int getStudentAttendanceCount(int studentId, String status) {
        String sql = "SELECT COUNT(*) FROM attendance WHERE student_id=? AND status=?";
      //  return jdbcTemplate.queryForObject(sql, new Object[]{studentId, status}, Integer.class);
        return jdbcTemplate.queryForObject(sql, Integer.class, studentId, status);
    }
    }
    
 
