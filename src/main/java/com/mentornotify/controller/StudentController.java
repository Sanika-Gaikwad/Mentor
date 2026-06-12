package com.mentornotify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mentornotify.dao.StudentDao;
import com.mentornotify.entity.Student;

@Controller
public class StudentController {

    @Autowired
    private StudentDao dao;

    // ===== Student Home =====
    @RequestMapping("/studenthome")
    public String home() {
        return "studenthome";
    }

    // ===== Add Form =====
    @RequestMapping("/student-add-form")
    public String addForm() {
        return "student-add";
    }

    // ===== Add Student =====
    @RequestMapping("/add-student")
    public String add(@ModelAttribute Student s, Model model) {
    	
    	// System.out.println("NAME = " + s.getName());
    	  //  System.out.println("CLASS = " + s.getClassName());  // 🔥 important
    	  //  System.out.println("MOBILE = " + s.getParentMobile());
    	  //  System.out.println("MENTOR = " + s.getMentorId());

        dao.addStudent(s);
        model.addAttribute("msg", "Student Added Successfully");
        return "success";
    }

    // ===== Update Form =====
    @RequestMapping("/student-update-form")
    public String updateForm() {
        return "student-update";
    }

    // ===== Update Student =====
    @RequestMapping("/update-student")
    public String update(@ModelAttribute Student s, Model model) {
        dao.updateStudent(s);
        model.addAttribute("msg", "Student Updated Successfully");
        return "success";
    }

    // ===== Delete Form =====
    @RequestMapping("/student-delete-form")
    public String deleteForm() {
        return "student-delete";
    }

    // ===== Delete Student =====
    @RequestMapping("/delete-student")
    public String delete(@RequestParam int id, Model model) {
        dao.deleteStudent(id);
        model.addAttribute("msg", "Student Deleted Successfully");
        return "success";
    }

    // ===== Get By ID Form =====
    @RequestMapping("/student-getbyid-form")
    public String getByIdForm() {
        return "student-getbyid";
    }

    // ===== Get By ID =====
    @RequestMapping("/get-student")
    public String getById(@RequestParam int id, Model model) {

        Student student = dao.getStudentById(id);

        if (student == null) {
            model.addAttribute("msg", "Student Not Found");
            return "success";
        }

        model.addAttribute("s", student);
        return "student-display";
    }

    // ===== Get All =====
    @RequestMapping("/students")
    public String getAll(Model model) {
        List<Student> list = dao.getAllStudents();
        model.addAttribute("list", list);
        return "student-displayAll";
    }
}