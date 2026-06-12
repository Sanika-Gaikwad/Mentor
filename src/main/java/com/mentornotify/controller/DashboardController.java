package com.mentornotify.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.mentornotify.dao.AttendanceDao;
import com.mentornotify.dao.MentorDao;
import com.mentornotify.dao.StudentDao;
import com.mentornotify.entity.Mentor;
import com.mentornotify.entity.Student;
import com.mentornotify.entity.User;

import javax.servlet.http.HttpSession;

@Controller
public class DashboardController {

    @Autowired
    private StudentDao studentDao;

    @Autowired
    private MentorDao mentorDao;

    @Autowired
    private AttendanceDao attendanceDao;

    // ===== Admin Dashboard =====
    @RequestMapping("/admin-dashboard")
    public String adminDashboard(Model model) {

        model.addAttribute("totalStudents", studentDao.getTotalStudents());
        model.addAttribute("totalMentors", mentorDao.getTotalMentors());
        model.addAttribute("presentToday", attendanceDao.getTodayAttendanceCount("Present"));
        model.addAttribute("absentToday", attendanceDao.getTodayAttendanceCount("Absent"));

        return "admin-dashboard";
    }

    // ===== Mentor Dashboard =====
    @RequestMapping("/mentor-dashboard")
    public String mentorDashboard(Model model, HttpSession session) {

        Integer mentorId = (Integer) session.getAttribute("mentorId");

        // 🔐 login check
        if (mentorId == null) {
            return "redirect:/mentor-login";
        }

        model.addAttribute("myStudents", studentDao.getStudentsByMentor(mentorId));
        model.addAttribute("presentToday", attendanceDao.getTodayAttendanceCount("Present"));
        model.addAttribute("absentToday", attendanceDao.getTodayAttendanceCount("Absent"));

        return "mentor-dashboard";
    }
 // ===== Student Dashboard =====
    @RequestMapping("/student-dashboard")
    public String studentDashboard(Model model, HttpSession session) {

        // Login check
        Object user = session.getAttribute("user");
        if (user == null) {
            return "redirect:/login"; // Not logged in → redirect
        }

        // Optional: fetch student-specific data
        // Example: list of mentor, attendance, etc.
        // model.addAttribute("myMentor", ...);
        // model.addAttribute("attendance", ...);

        return "student-dashboard"; // maps to student-dashboard.jsp
    }
}