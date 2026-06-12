package com.mentornotify.mapper;

import java.sql.ResultSet;
import java.sql.SQLException;

import org.springframework.jdbc.core.RowMapper;

import com.mentornotify.entity.Mentor;

public class MentorRowMapper implements RowMapper<Mentor> {

    @Override
    public Mentor mapRow(ResultSet rs, int rowNum) throws SQLException {

        Mentor m = new Mentor();
        m.setMentorId(rs.getInt("mentor_id"));
        m.setName(rs.getString("name"));
        m.setEmail(rs.getString("email"));
        m.setMobile(rs.getString("mobile"));

        return m;
    }
}