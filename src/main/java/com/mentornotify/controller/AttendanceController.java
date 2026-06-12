package com.mentornotify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mentornotify.dao.AttendanceDao;
import com.mentornotify.dao.NotificationDao;
import com.mentornotify.entity.Attendance;

@Controller
public class AttendanceController {

    @Autowired
    private AttendanceDao dao;
    
    @Autowired
    private NotificationDao notificationDao;

    // form open
    @RequestMapping("/attendance-form")
    public String form() {
        return "attendance-add";
    }

    // save attendance
    @RequestMapping("/mark-attendance")
    public String mark(@ModelAttribute Attendance a, Model model) {
    	 // 1️⃣ Mark attendance in DB
        dao.markAttendance(a);
        
        // 2️⃣ Notify parent if student is absent
        if("Absent".equalsIgnoreCase(a.getStatus())) {
            notificationDao.notifyParent(a.getStudentId(), "Your child was absent today");
        }

        // 3️⃣ Add success message
        model.addAttribute("msg", "Attendance Marked Successfully");

        return "success";
    }
    
 // ===== Attendance Report Form =====
    @RequestMapping("/attendance-report-form")
    public String reportForm() {
        return "attendance-report";
    }

    // ===== Attendance Report =====
    @RequestMapping("/attendance-report")
    public String getReport(@RequestParam(name="studentId", required=false) Integer studentId, Model model) {

        List<Attendance> list;

        if (studentId != null) {
            list = dao.getAttendanceByStudent(studentId);
        } else {
            list = dao.getAllAttendance();
        }

        int totalPresent = 0;
        int totalAbsent = 0;

        for(Attendance a : list){
            if("Present".equalsIgnoreCase(a.getStatus())){
                totalPresent++;
            } else if("Absent".equalsIgnoreCase(a.getStatus())){
                totalAbsent++;
            }
        }

        model.addAttribute("list", list);
        model.addAttribute("totalPresent", totalPresent);
        model.addAttribute("totalAbsent", totalAbsent);

        if(list.isEmpty()){
            model.addAttribute("msg", "No Attendance Found");
            return "success";
        }

        return "attendance-report-display";
    }
    
   
}