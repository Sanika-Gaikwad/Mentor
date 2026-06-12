package com.mentornotify.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.mentornotify.dao.MentorDao;
import com.mentornotify.entity.Mentor;

@Controller
public class MentorController {

    @Autowired
    private MentorDao dao;
    
    @RequestMapping("/")
    public String index() {
        return "index";
    }

    // ===== Home =====
    @RequestMapping("/mentorhome")
    public String home() {
        return "mentorhome";
    }

    // ===== Add =====
    @RequestMapping("/mentor-add-form")
    public String addForm() {
        return "mentor-add";
    }

    @RequestMapping("/add-mentor")
    public String add(@ModelAttribute Mentor m, Model model) {
        dao.addMentor(m);
        model.addAttribute("msg", "Mentor Added Successfully");
        return "success";
    }

    // ===== Update =====
    @RequestMapping("/mentor-update-form")
    public String updateForm() {
        return "mentor-update";
    }

    @RequestMapping("/update-mentor")
    public String update(@ModelAttribute Mentor m, Model model) {
        dao.updateMentor(m);
        model.addAttribute("msg", "Mentor Updated Successfully");
        return "success";
    }

    // ===== Delete =====
    @RequestMapping("/mentor-delete-form")
    public String deleteForm() {
        return "mentor-delete";
    }

    @RequestMapping("/delete-mentor")
    public String delete(@RequestParam int id, Model model) {
        dao.deleteMentor(id);
        model.addAttribute("msg", "Mentor Deleted Successfully");
        return "success";
    }

    // ===== Get by ID =====
    @RequestMapping("/mentor-getbyid-form")
    public String getByIdForm() {
        return "mentor-getbyid";
    }

    @RequestMapping("/get-mentor")
    public String getById(@RequestParam int id, Model model) {

        Mentor mentor = dao.getMentorById(id);

        if (mentor == null) {
            model.addAttribute("mentor", null);
        } else {
            model.addAttribute("mentor", mentor);
        }

        return "mentor-display";
    }
    // ===== Get All =====
    @RequestMapping("/mentors")
    public String getAll(Model model) {
        List<Mentor> list = dao.getAllMentors();
        model.addAttribute("list", list);
        return "mentor-displayAll";
    }
}