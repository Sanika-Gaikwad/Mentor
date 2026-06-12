package com.mentornotify.dao;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Component;

import com.mentornotify.entity.User;
import com.mentornotify.mapper.UserRowMapper;

@Component
public class UserDao {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    // ===== GET USER BY USERNAME & PASSWORD =====
    public User getUserByUsernameAndPassword(String username, String password) {
        String sql = "SELECT * FROM users WHERE username=? AND password=?";
        List<User> list = jdbcTemplate.query(sql, new UserRowMapper(), username, password);
        return list.isEmpty() ? null : list.get(0);
    }

    // ===== GET USER BY USERNAME =====
    public User getUserByUsername(String username) {
        String sql = "SELECT * FROM users WHERE username=?";
        List<User> list = jdbcTemplate.query(sql, new UserRowMapper(), username);
        return list.isEmpty() ? null : list.get(0);
    }

    // ===== ADD USER (SIGNUP) =====
    public void addUser(User u) {
        Object[] args = {u.getUsername(), u.getPassword(), u.getRole()};
        jdbcTemplate.update("INSERT INTO users(username, password, role) VALUES(?,?,?)", args);
    }

    // ===== GET ALL USERS =====
    public List<User> getAllUsers() {
        return jdbcTemplate.query("SELECT * FROM users", new UserRowMapper());
    }
}