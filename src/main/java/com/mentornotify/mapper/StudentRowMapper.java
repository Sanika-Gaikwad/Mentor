package com.mentornotify.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.mentornotify.entity.Student;

public class StudentRowMapper implements RowMapper<Student> {

    @Override
    public Student mapRow(ResultSet rs, int rowNum) throws SQLException {

        Student s = new Student();

        s.setStudentId(rs.getInt("student_id"));
        s.setName(rs.getString("name"));
        s.setClassName(rs.getString("student_class"));
        s.setParentMobile(rs.getString("parent_mobile"));
        s.setMentorId(rs.getInt("mentor_id"));

        return s;
    }
}