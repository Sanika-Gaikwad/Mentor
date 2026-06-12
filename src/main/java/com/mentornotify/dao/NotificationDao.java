package com.mentornotify.dao;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

@Component
public class NotificationDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // Phase 1: mock notification → console + optional DB insert
    public void notifyParent(int studentId, String message) {

        // Console log
        System.out.println("Mock Notification Sent to parent of studentId " + studentId + ": " + message);

        // Optional: save to DB
        String sql = "INSERT INTO attendance_notification(student_id, status, message) VALUES (?, ?, ?)";
        jdbcTemplate.update(sql, studentId, "Absent", message);
    }
}