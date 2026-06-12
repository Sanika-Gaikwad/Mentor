package com.mentornotify.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.mentornotify.entity.Mentor;
import com.mentornotify.mapper.MentorRowMapper;

@Component
public class MentorDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ===== INSERT =====
    public void addMentor(Mentor m) {
        Object[] args = { m.getName(), m.getEmail(), m.getMobile() };
        jdbcTemplate.update(
                "INSERT INTO mentor(name, email, mobile) VALUES (?, ?, ?)",
                args);
    }

    // ===== UPDATE =====
    public void updateMentor(Mentor m) {
        Object[] args = {
                m.getName(),
                m.getEmail(),
                m.getMobile(),
                m.getMentorId()
        };

        jdbcTemplate.update(
                "UPDATE mentor SET name=?, email=?, mobile=? WHERE mentor_id=?",
                args);
    }

    // ===== DELETE =====
    public void deleteMentor(int id) {
        jdbcTemplate.update("DELETE FROM mentor WHERE mentor_id=?", id);
    }

    // ===== GET BY ID =====
    public Mentor getMentorById(int id) {
        try {
            return jdbcTemplate.queryForObject(
                    "SELECT * FROM mentor WHERE mentor_id=?",
                    new MentorRowMapper(),
                    id);
        } catch (Exception e) {
            return null; // ID नसल्यास null
        }
    }

    // ===== GET ALL =====
    public List<Mentor> getAllMentors() {
        return jdbcTemplate.query(
                "SELECT * FROM mentor",
                new MentorRowMapper());
    }
    
    public int getTotalMentors() {
        String sql = "SELECT COUNT(*) FROM mentor";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }
}