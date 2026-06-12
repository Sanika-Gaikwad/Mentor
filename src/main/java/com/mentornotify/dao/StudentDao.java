package com.mentornotify.dao;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.mentornotify.entity.Student;
import com.mentornotify.mapper.StudentRowMapper;

@Component
public class StudentDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ===== INSERT =====
    public void addStudent(Student s) {
        Object[] args = {
                s.getName(),
                s.getClassName(),
                s.getParentMobile(),
                s.getMentorId()
        };

        jdbcTemplate.update(
                "INSERT INTO student(name, student_class, parent_mobile, mentor_id) VALUES (?, ?, ?, ?)",
                args);
    }

    // ===== UPDATE =====
    public void updateStudent(Student s) {
        Object[] args = {
                s.getName(),
                s.getClassName(),
                s.getParentMobile(),
                s.getMentorId(),
                s.getStudentId()
        };

        jdbcTemplate.update(
                "UPDATE student SET name=?, student_class=?, parent_mobile=?, mentor_id=? WHERE student_id=?",
                args);
    }

    // ===== DELETE =====
    public void deleteStudent(int id) {
        jdbcTemplate.update("DELETE FROM student WHERE student_id=?", id);
    }

    // ===== GET BY ID =====
   public Student getStudentById(int id) {
        List<Student> list = jdbcTemplate.query(
                "SELECT * FROM student WHERE student_id=?",
                new StudentRowMapper(),
                id);

        return list.isEmpty() ? null : list.get(0);
   }
    

    // ===== GET ALL =====
    public List<Student> getAllStudents() {
        return jdbcTemplate.query(
                "SELECT * FROM student",
                new StudentRowMapper());
    }
    
 // ===== Total Students =====
    public int getTotalStudents() {
        String sql = "SELECT COUNT(*) FROM student";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    // ===== Students per Mentor =====
    public int getStudentsByMentor(int mentorId) {
        String sql = "SELECT COUNT(*) FROM student WHERE mentor_id=?";
        return jdbcTemplate.queryForObject(sql, new Object[]{mentorId}, Integer.class);
    }
}