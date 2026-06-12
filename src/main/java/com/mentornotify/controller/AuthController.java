package com.mentornotify.controller;

import javax.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import com.mentornotify.dao.UserDao;
import com.mentornotify.entity.User;

@Controller
public class AuthController {

    @Autowired
    private UserDao userDao;

    // ===== LOGIN FORM =====
    @GetMapping("/login")
    public String loginForm() {
        return "login"; // login.jsp
    }

    // ===== LOGIN PROCESS =====
    @PostMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        @RequestParam String role, // role select from form
                        HttpSession session,
                        Model model) {

        User user = userDao.getUserByUsernameAndPassword(username, password);

        if(user != null && user.getRole().equalsIgnoreCase(role)) {
            session.setAttribute("user", user); // session save
            
            if(role.equalsIgnoreCase("mentor")) {
                session.setAttribute("mentorId", user.getUserId()); // <-- crucial
            }

            // redirect based on role
            switch(role.toLowerCase()) {
                case "admin": return "redirect:/admin-dashboard";
                case "mentor": return "redirect:/mentor-dashboard";
                case "student": return "redirect:/student-dashboard";
            }
        }

        model.addAttribute("msg", "Invalid Credentials or Role mismatch");
        return "login";
    }

    // ===== SIGNUP FORM =====
    @GetMapping("/signup")
    public String signupForm() {
        return "signup"; // signup.jsp
    }

    // ===== SIGNUP PROCESS =====
    @PostMapping("/signup")
    public String signup(@RequestParam String username,
                         @RequestParam String password,
                         @RequestParam String role,
                         Model model) {

        if(userDao.getUserByUsername(username) != null) {
            model.addAttribute("msg", "Username already exists");
            return "signup";
        }

        User u = new User();
        u.setUsername(username);
        u.setPassword(password);
        u.setRole(role);

        userDao.addUser(u);
        model.addAttribute("msg", "Signup Successful! Please login.");
        return "login";
    }

    // ===== LOGOUT =====
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}